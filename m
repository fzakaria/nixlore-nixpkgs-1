From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [release-24.11] treewide: migrate fetchgit rev = "refs/tags/..." to tag
Date: Sun, 12 Jan 2025 18:30:16 +0000
Message-ID: <373256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373256
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a redo of https://github.com/NixOS/nixpkgs/pull/368177 on `release-24.11`, not because of "correctness" but to alleviate automatic backport conflicts.
The script was adapted _(see `data1c`)_ to only migrate packages that already use `tag` on master:
```shell
#!/usr/bin/env nix-shell
#!nix-shell --pure -i bash -p ripgrep sd jq git lix delta

export NIXPKGS_ALLOW_UNFREE=1
export NIXPKGS_ALLOW_INSECURE=1
export NIXPKGS_ALLOW_BROKEN=1

git restore .

test -s packages.json || ( set -x;
  time nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f ./. -qaP --json --meta --out-path --drv-path --show-trace --no-allow-import-from-derivation > packages.json
)

jq <packages.json 'to_entries[] | select(.value.meta.position==null|not) | "\(.key)\t\(.value.meta.position)"' -r |
    sed -e "s#\t$(realpath .)/#\t#" |
    sed -e 's#:\([0-9]*\)$#\t\1#' |
    tr '0123456789' '9876543210' | sort | tr '0123456789' '9876543210' |
    grep . |
    grep -iv haskell |
    grep -iv /top-level/ |
    grep -iv chicken |
    grep -iv build |
    grep -E '/(package|default)\.nix' |
    while read attrpath fname col; do
        grep -qE "(fetchgit|fetchFromGitHub)" "$fname" || continue
        grep -qF 'rev = "refs/tags/' "$fname" || continue

        echo "$attrpath"

        data1a="$(nix eval --impure  --expr 'with import ./. {}; { inherit ('"$attrpath"') meta drvPath; _outPath='"$attrpath"'.outPath; src = { inherit ('"$attrpath"'.src) drvPath; _outPath='"$attrpath"'.src.outPath; }; }' --json)"
        data1b="$(nix eval --impure  --expr 'with import ./. {}; { src = { inherit ('"$attrpath"'.src) rev tag; }; }' --json)"
        data1c="$(nix eval --impure  --expr 'with import ../../master {}; '"$attrpath"'.src.tag != null' --json)"
        test -n "$data1a" || continue
        test -n "$data1b" || continue
        test "$data1c" = "true" || continue

        # test if src builds
        #if ! nix-build . -A "$attrpath".src ; then
        #    continue # /shrug
        #fi

        # extract tag
        tag="$(grep -E '\brev = "refs/tags/(.*)";' "$fname" -o | cut -d'"' -f2 | cut -d/ -f3-)"

        test -n "$tag" || continue
        [[ $(wc -l <<<"$tag") -eq 1 ]] || continue

        (set -x
            # convert rev -> tag
            sd '\brev = "refs/tags/(.*)";'  'tag = "$1";'  "$fname"
            sd '\btag = "\$\{(.*)\}";'      'tag = $1;'    "$fname"

            # fix meta changelog (YAGNI)
            sd -F '/releases/tag/${self.src.rev}'        '/releases/tag/'"$tag"  "$fname"
            sd -F '/releases/tag/${src.rev}'             '/releases/tag/'"$tag"  "$fname"
            sd -F '/releases/tag/${finalAttrs.src.rev}'  '/releases/tag/'"$tag"  "$fname"

            # undo https://github.com/NixOS/nixpkgs/pull/338301
            sd -F '/releases/tag/${lib.removePrefix "refs/tags/" src.rev}'             '/releases/tag/'"$tag"  "$fname"
            sd -F '/releases/tag/${lib.removePrefix "refs/tags/" finalAttrs.src.rev}'  '/releases/tag/'"$tag"  "$fname"
            sd -F '/releases/tag/${lib.removePrefix "refs/tags/" self.src.rev}'        '/releases/tag/'"$tag"  "$fname"
        )

        data2a="$(nix eval --impure  --expr 'with import ./. {}; { inherit ('"$attrpath"') meta drvPath; _outPath='"$attrpath"'.outPath; src = { inherit ('"$attrpath"'.src) drvPath; _outPath='"$attrpath"'.src.outPath; }; }' --json)"
        data2b="$(nix eval --impure  --expr 'with import ./. {}; { src = { inherit ('"$attrpath"'.src) rev tag; }; }' --json)"

        if ! test "$data1a" = "$data2a"; then
            >&2 echo "meta or {,src.}{drvPath,outPath} changed"
            git diff | delta --paging=never
            diff -u <(echo $data1a) <(echo $data2a) | delta --paging=never
            (set -x; git restore "$fname")
            continue
        fi

        if test "$data1b" = "$data2b"; then
            >&2 echo "src.tag didn't change"
            diff -u <(echo $data1b) <(echo $data2b) | delta --paging=never
            git diff | delta --paging=never
            (set -x; git restore "$fname")
            continue
        fi

        # test if src build, this check the FOD hash
        # not needed since outPath and drvPath are unchanged
        #if ! nix-build . -A "$attrpath".src --check ; then
        #    >&2 echo "src doesn't build"
        #    git diff | delta --paging=never
        #    (set -x; git restore "$fname")
        #    continue
        #fi

        # stage
        (set -x;
            git add "$fname"
            # git commit -m "$attrpath: migrate fetchgit from rev to tag"
        )
    done


test -s packages2.json || ( set -x;
  time nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f ./. -qaP --json --meta --out-path --drv-path --show-trace --no-allow-import-from-derivation > packages2.json
)
```
I went through the `nix-env` diff and fixed all eval failures in a separate commit.
The remaining diff to `packages.json` after my fixups may be found here:

https://gist.github.com/pbsds/465391bdf3edf34ad5cd73cbe4d92260#file-packages-diff

Also included are the `nix-diff` output and a `diff -r` of the one changed storepath.

I've looked into various fixups of the original treewide to see if they apply here:

* https://github.com/NixOS/nixpkgs/commit/5bd568bc9056dd2dab47db26ef61e1158f5f35ff is not in `release-24.11`
* https://github.com/NixOS/nixpkgs/commit/8474e7afed5675c7061d3a6a90b0a93b05a31b1c does have the `v` prefix on `release-24.11` ([image](https://github.com/user-attachments/assets/3c6dfbb5-e91a-411f-a3a4-c3b7e61d8902))
* https://github.com/NixOS/nixpkgs/commit/3e01e22b135d25b152af0bb56117301f0b3ab730 was fixed in my fixup commit
* https://github.com/NixOS/nixpkgs/commit/8defe4cd76245340e279332d7d8370dda567b3f3 was also fixed in my fixup commit
* https://github.com/NixOS/nixpkgs/commit/4784bc20c8a1a88bdeae6e0a866575a468da1c87 was also fixed in my fixup commit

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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373256
base-commit: 4bbb7630d8211ca57c8d67ad75f2ca7100f6d248
