From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fetchCargoVendor: inherit pname+version
Date: Fri, 30 May 2025 02:39:39 +0000
Message-ID: <412224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412224
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

candidate for https://github.com/NixOS/nixpkgs/issues/346453, but may not need repeating.

Should be zero rebuilds. Made with:
```shell
#!/usr/bin/env nix-shell
#!nix-shell -I nixpkgs=. --pure -i bash -p ripgrep sd jq git git-wait lix util-linux diffutils delta

export NIX_PATH= # no nixpkgs-overlays plz
export NIXPKGS_CONFIG= # no surprises plz

export NIXPKGS_ALLOW_UNFREE=1
export NIXPKGS_ALLOW_INSECURE=1
export NIXPKGS_ALLOW_BROKEN=1

git-wait restore .

mk_packages_json() (
  set -x
  time nix-env  \
    --extra-experimental-features no-url-literals  \
    --option system x86_64-linux  \
    -f ./.  \
    -qaP  \
    --json \
    --meta \
    --drv-path \
    --out-path \
    --show-trace \
    --no-allow-import-from-derivation  \
    --arg config '{ allowAliases = false; }'
)

test -s packages.json || {
   mk_packages_json > packages.json
}

list_attrpath_fname_column() {
    jq <packages.json 'to_entries[] | select(.value.meta.position==null|not) | "\(.key)\t\(.value.meta.position)"' -r |
        sed -e "s#\t$(realpath .)/#\t#" |
        sed -e 's#:\([0-9]*\)$#\t\1#' |
        grep . |
        grep -iv haskell |
        grep -iv /top-level/ |
        grep -iv chicken |
        grep -iv build |
        grep -E '/(package|default)\.nix'
}

eval_package_outputs() {
  local attrpath="$1"
  nix eval \
    --log-format raw \
    --impure \
    --json \
    --expr '
      with import ./. {};
      let
        fixup = attrs: lib.attrsets.mapAttrs'"'"' (k: v: lib.nameValuePair (if k != "outPath" then k else "outPath_") v) attrs;
      in
        lib.attrsets.filterAttrsRecursive (n: v: !lib.isFunction v) (fixup {
          inherit ('"${attrpath}"') pname version drvPath outPath passthru meta;
          src = fixup { inherit ('"${attrpath}"'.src) name drvPath outPath; };
          cargoDeps = fixup { inherit ('"${attrpath}"'.cargoDeps) name drvPath outPath; };
        })
      ' |
    sd '.nix:[0-9]+"' '.nix:XX"' |
    sd '"line":[0-9]+,' '"line":"XX",' |
    sd '"line":[0-9]+}' '"line":"XX"}'
}

while read attrpath fname column; do
    grep -qF 'name = "${pname}-${version}";' "$fname" || continue
    grep -qF 'cargoDeps = '                  "$fname" || continue

    echo | (
        echo "$attrpath"

        pkgdata="$(eval_package_outputs "$attrpath")" || exit
        test -n "$pkgdata" || exit

        (set -x
            sd -F 'name = "${pname}-${version}";' 'inherit pname version;' "$fname"
            sd 'inherit src;'$'\n'' *inherit pname version;' 'inherit pname version src;' "$fname"
            sd 'inherit pname version;'$'\n'' *inherit src;' 'inherit pname version src;' "$fname"
        )

        pkgdata2="$(eval_package_outputs "$attrpath")"
        if [[ "$pkgdata" = "$pkgdata2" ]]; then
            (set -x; git-wait add "$fname")
        else
            diff -u <(cat <<<"$pkgdata") <(cat <<<"$pkgdata2") | delta
            (set -x; git-wait restore "$fname")
        fi

    )

done < <( list_attrpath_fname_column )

git restore .

mk_packages_json > packages2.json
```
With manual modifications to join the remaining `inherit` statements that the script could not.

The script checks that the `drvPath` of `cargoDeps` is unchanged (FODs only lock `outPath`), which ensures that this code change makes no difference to the cargo crate fetchers.

I compared packages.json and packages2.json to ensure there are no eval errors introduced.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412224
base-commit: 6bfd7663660ecf5336c1054e9e877824a4f84954
