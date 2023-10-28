From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add hotlinks to package and module reviewing guides, minor touchups
Date: Sat, 28 Oct 2023 03:14:00 +0000
Message-ID: <263575.c1783679445@nixpkgs.nixlore.dev>
In-Reply-To: <263575@nixpkgs.nixlore.dev>
References: <263575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263575#issuecomment-1783679445
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've committed heinous crimes, but alas we do have a prototype:
```nix
{ pkgs ? import ./. {}
, lib ? pkgs.lib
}:

with pkgs;

let
  src = let
    toLink = path: {
      inherit path;
      name = lib.removePrefix "${toString ./.}/" (toString path);
    };
  in pkgs.linkFarm "nixpkgs-gfm-docs" (map toLink [
    ./CONTRIBUTING.md
    ./README.md
    ./doc/README.md
    ./lib/README.md
    ./lib/path/README.md
    ./maintainers/README.md
    ./nixos/README.md
    ./pkgs/README.md
    ./pkgs/by-name/README.md
    ./pkgs/test/nixpkgs-check-by-name/README.md
  ]);
in
  runCommand "test-nixpkgs-gfm-links" {
    nativeBuildInputs = [ htmlq pandoc ];
  } ''
    md2html() {
      local fname="$1" # relative to ${src}
      if test -f html-cache/"$fname"; then
        cat html-cache/"$fname"
      else
        mkdir -p "$(dirname html-cache/"$fname")"
        pandoc ${src}/"$fname" --from gfm --to html | tee html-cache/"$fname"
      fi
    }

    return_code=0

    shopt -s globstar
    for fname in ${src}/**/*.md; do
      fname="''${fname#${src}/}" # strip nix store prefix

      get_links() (
        set +o pipefail
        md2html "$fname" \
          | htmlq a --attribute href --base file:///"$fname" \
          | grep '^file:///' \
          | cut -d/ -f4- \
          | grep -E '\.md(#.*)?$' \
          | sort -u
      )

      while IFS=# read target anchor; do
        if ! test -f ${src}/"$target"; then
          >&2 echo "ERROR ($fname): resolved reference not found: $target"
          return_code=1
          continue
        fi

        test -n "$anchor" || continue

        if test -z "$(md2html "$target" | htmlq "#$anchor")"; then
          >&2 echo "ERROR ($fname): resolved reference not found: $target#$anchor"
          return_code=1
        fi
      done < <(get_links)

    done

    touch $out
    exit $return_code
  ''
```
Output:
```
test-nixpkgs-gfm-links> ERROR (CONTRIBUTING.md): resolved reference not found: CONTRIBUTING.md#backporting-changes
test-nixpkgs-gfm-links> ERROR (CONTRIBUTING.md): resolved reference not found: CONTRIBUTING.md#sec-package-naming
test-nixpkgs-gfm-links> ERROR (nixos/README.md): resolved reference not found: CONTRIBUTING.md#file-naming
test-nixpkgs-gfm-links> ERROR (pkgs/README.md): resolved reference not found: CONTRIBUTING.md#file-naming
```
The first two are genuine errors, and the last two are due to my code not handling `name=...` in addition to `id=...`. This could be fixed.
