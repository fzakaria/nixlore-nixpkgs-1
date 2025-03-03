From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: migrate to lib.cmakeBool and lib.cmakeFeature
Date: Mon, 03 Mar 2025 23:17:19 +0000
Message-ID: <386865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386865
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this using bash not because I should've, but because I could. Next time however i think i'll reach for tree-sitter. Somewhere between the multiprocessing concurrency limiting, all the mutex logic, boolean expression rewriting using regex and making cmake configurations deterministic i started regretting my choices.

Candidates were made with
```shell
set -euo pipefail

N_WORKERS=4
NIX_BUILD_ARGS=( -j1 ) # remote builders to brrr

export GIT_FLOCK="$(mktemp)"
git-wait() {
    flock "$GIT_FLOCK" --command "git $(printf " %q" "$@")"
}

available_platforms=(
    x86_64-linux
    # aarch64-linux
    # x86_64-darwin
    # aarch64-darwin
)

get_cmake_config_drv_path() {
    local system="$1"
    local attrpath="$2"
    nix eval --impure --system "$system" -f default.nix "$attrpath" --apply "$(cat <<"EOF"
      x: (x.overrideAttrs (old: {
        phases = [ "unpackPhase" "patchPhase" "configurePhase" "installPhase" ];
        doBuild = false;
        doCheck = false;
        doInstallCheck = false;
        NIX_OUTPATH_USED_AS_RANDOM_SEED = "/nix/store/nj1na0qwqhpd128vr71p70hz9jyhnz5x";
        installPhase = ''
          shopt -s nullglob

          # remove external cached variables, essentially those from cmakeFlags, found between:
          # ########################
          # # EXTERNAL cache entries
          # ########################
          # ...
          # ########################
          # # INTERNAL cache entries
          # ########################
          test -s ./CMakeCache.txt && \
            sed -i '/^# EXTERNAL cache entries$/,/^# INTERNAL cache entries$/d' CMakeCache.txt

          # Cmake does not order makefile targets deterministically
          for fname in **/Makefile **/Makefile2; do
            data="$(cat "$fname")"
            sort <<<"$data" >$fname
          done

          # cat all configure files to $out, retain filenames
          find . -type f -print0 | sort --zero-terminated | xargs -0 --max-args=100 tail -n+1 \
            | sed -E 's@/nix/store/[^ /]+@@g' \
            >$out

          # Remove randomness from output.
          # I love how "deterministic builds" only care about the output
          # artifacts and not the intermediate build configuration artifacts.
          # The alternative to this find-replace madness would be to make mkdtemp(3) deterministic
          # https://github.com/Kitware/CMake/blob/3bdf63e84db42e63e4ce1b364d6274ef401009d4/Source/cmCoreTryCompile.cxx#L503-L505
          # https://github.com/Kitware/CMake/blob/3bdf63e84db42e63e4ce1b364d6274ef401009d4/Source/cmSystemTools.cxx#L1449
          sed_args=$(printf ' -e s@%q@xxxxx@g' $({
              strings $out | grep -oE '/build/[A-Za-z0-9]+\.(s|res)' | cut -d/ -f3 | cut -d. -f1 | grep -vE '(CMAKE|CMake|Linking)' | grep -E '^.{6}.*$'
              strings $out | grep -oE '/TryCompile-[A-Za-z0-9]+' | cut -d- -f2
              strings $out | grep -oE 'CMakeFiles/cmTC_[A-Za-z0-9]+\.dir' | cut -d/ -f2 | cut -d. -f1
          } | sort -u))
          sed -i $out $sed_args
          # echo "sed_args=$sed_args" >>$out
        '';
      })).drvPath
EOF
)" --raw
}

rewrite_cmake_flags() {
    for fname in "$@"; do

    sd '"-D([A-Za-z0-9_-]+)(?::STRING)?=((?:\$\{[^}]*\}|\\.|[^\\"$])*)"'                    '(lib.cmakeFeature "$1" "$2")'  "$fname"  # "-Dfoo=bar" -> (cmakeFeature "foo" "bar")
    sd '"-D([A-Za-z0-9_-]+):(?:BOOL|bool)=(?:ON|On|on|TRUE|True|true)"'                    '(lib.cmakeBool "$1" true)'     "$fname"  # "-Dfoo:bool=on" -> (cmakeBool "foo" true)
    sd '"-D([A-Za-z0-9_-]+):(?:BOOL|bool)="(?:OFF|Off|off|FALSE|False|false)"\)"'          '(lib.cmakeBool "$1" true)'     "$fname"  # "-Dfoo:bool=off" -> (cmakeBool "foo" false)
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" "\\"((?:\$\{[^}]*\}|\\.|[^ \\"$])*)\\""\)'  '(lib.cmakeFeature "$1" "$2")'  "$fname"  # "\"foo\"" -> "foo"
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" "(?:ON|On|on|TRUE|True|true)"\)'            '(lib.cmakeBool "$1" true)'     "$fname"  # cmakeFeature -> cmakeBool
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" "(?:OFF|Off|off|FALSE|False|false)"\)'      '(lib.cmakeBool "$1" false)'    "$fname"  # cmakeFeature -> cmakeBool
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" "\$\{([^}! ]*)\}"\)'                        '(lib.cmakeFeature "$1" $2)'    "$fname"  # "${foobar}" -> foobar
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" "\$\{([^}]*)\}"\)'                          '(lib.cmakeFeature "$1" ($2))'  "$fname"  # "${foo bar}" -> (foo bar)

    # (lib.cmakeFeature foo (if bar then "ON" else "OFF")) -> (lib.cmakeBool foo bar)
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" \(if (.*) then "(?:ON|on|TRUE|True|true)" else "(?:OFF|Off|off|FALSE|False|false)"\)\)'   '(lib.cmakeBool "$1" ($2))'     "$fname"
    sd '\(lib\.cmakeFeature "([A-Za-z0-9_-]+)" \(if (.*) then "(?:OFF|off|FALSE|False|false)" else "(?:ON|On|on|TRUE|True|true)"\)\)'    '(lib.cmakeBool "$1" (!($2)))'  "$fname"

    # ensure first `lib.optional (lib.cmakeBool ...)` is prefixed with `++`
    sd '^( *)cmakeFlags *=[ \n]*lib\.optional ' '${1}cmakeFlags = [\n$1  ]\n$1  ++ lib.optional ' "$fname"

    # lib.optional foo (lib.cmakeBool "asd" true) -> lib.cmakeBool "asd" foo
    sd ' \+\+ lib\.optional ([a-zA-Z0-9.]+) \(lib.cmakeBool "([A-Za-z0-9_-]+)" true\)'        ' ++ [ (lib.cmakeBool "$2" $1) ]'     "$fname"
    sd ' \+\+ lib\.optional ([a-zA-Z0-9.]+) \(lib.cmakeBool "([A-Za-z0-9_-]+)" false\)'       ' ++ [ (lib.cmakeBool "$2" (!$1)) ]'  "$fname"
    sd ' \+\+ lib\.optional \(([^)]+)\) \(lib.cmakeBool "([A-Za-z0-9_-]+)" true\)'            ' ++ [ (lib.cmakeBool "$2" ($1)) ]'   "$fname"
    sd ' \+\+ lib\.optional \(([^)]+)\) \(lib.cmakeBool "([A-Za-z0-9_-]+)" false\)'           ' ++ [ (lib.cmakeBool "$2" (!($1))) ]'  "$fname"

    # joining logic
    sd '^( *)\+\+ \[ \(lib.cmakeBool "([A-Za-z0-9_-]+)" (.*)\) \]'   '$1++ [\n$1  (lib.cmakeBool "$2" (!($3)))\n$1]'  "$fname"
    # sd '^( *)([^ ].*)( \+\+ lib\.optional ([a-zA-Z0-9.]+|\(([^)]+)\)) \(lib.cmakeBool "[A-Za-z0-9_-]+" .*\))'  '${1}${2}\n ${1}  $3'  "$fname"
    # split `] ++` into two lines
    sd '^( *)\] \+\+ ' '$1]\n$1++ ' "$fname"
    # strip `]\n++ [`
    sd '\n( *)\]\n *\+\+ \[$' '' "$fname"

    # undo ++ prefixing for first `lib.optional (lib.cmakeBool ...)`
    sd '^( *)cmakeFlags = \[\n *\]\n *\+\+ lib\.optional ' '${1}cmakeFlags =\n${1}  lib.optional ' "$fname"

    # simplify bool expressions
    # sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!!(.*)\)\)'                 '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!\(\((.*)\)\)\)\)'          '(lib.cmakeBool "$1" (!($2)))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!\(!(.*)\)\)\)'             '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(\((.*)\)\)'                 '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!(.*) == (.*)\)\)'          '(lib.cmakeBool "$1" ($2 != $3))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!(.*) != (.*)\)\)'          '(lib.cmakeBool "$1" ($2 == $3))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \((.*) == false\)\)'          '(lib.cmakeBool "$1" (!($2)))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \((.*) != false\)\)'          '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \((.*) == true\)\)'           '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \((.*) != true\)\)'           '(lib.cmakeBool "$1" (!($2)))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!\(!(.*)\)\)\)'             '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(\((.*)\)\)'                 '(lib.cmakeBool "$1" ($2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(!\(([A-Za-z0-9._-]+)\)\)\)' '(lib.cmakeBool "$1" (!$2))'  "$fname"
    sd '\(lib.cmakeBool "([A-Za-z0-9_-]+)" \(([A-Za-z0-9._-]+)\)\)'      '(lib.cmakeBool "$1" $2)'  "$fname"

    done
}

list_attrpath_fname_col() {
    test -s packages.json || ( set -x;
        time nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f ./. -qaP --json --meta --show-trace --no-allow-import-from-derivation > packages.json
    )

    jq <packages.json 'to_entries[] | select(.value.meta.position==null|not) | "\(.key)\t\(.value.meta.position)"' -r \
        | sed -e "s#\t$(realpath .)/#\t#" \
        | sed -e 's#:\([0-9]*\)$#\t\1#' \
        | tr '0123456789' '9876543210' | sort | tr '0123456789' '9876543210' \
        | grep . \
        | grep -iv haskell \
        | grep -iv /top-level/ \
        | grep -iv chicken \
        | grep -iv build \
        | grep -E '/(package|default)\.nix'
}

git-wait restore .
rm -r results-configure || true
mkdir -p results-configure

flockdir=$(mktemp -d)
declare -i COUNT=0
while read attrpath fname col; do
    grep -q cmakeFlags "$fname" || continue
    grep -q -E '(lib\.cmakeFeature|"-D[A-Za-z0-9_-]+(:[A-Za-z]+)?=((\$\{[^}]*\}|[^"$])*)")' "$fname" || continue
    grep -q mesonFlags "$fname" && continue || true

    echo "$attrpath"
    echo | (
        # mutex on fname
        flock --nonblock 200 || {
            >&2 echo "failed to aquire lock for $fname"
            exit 1
        }

        was_formatted=$(nixfmt --check "$fname" >&/dev/null && echo true || echo false)

        config_pre_drv=()
        for system in "${available_platforms[@]}"; do
            config_pre_drv+=("$(get_cmake_config_drv_path "$system" "$attrpath")") || true
        done
        [[ -n "${config_pre_drv[*]}" ]] || exit

        rewrite_cmake_flags "$fname"
        if git-wait diff --exit-code --quiet "$fname"; then
            exit
        fi

        abort() {
            git-wait restore "$fname"
            exit 1
        }
        trap 'git-wait restore "$fname"' ERR EXIT

        if $was_formatted; then
            nixfmt "$fname" || abort # syntax error
        else
            nixfmt --verify "$fname" || abort # syntax error
        fi

        config_post_drv=()
        for system in "${available_platforms[@]}"; do
            config_post_drv+=("$(get_cmake_config_drv_path "$system" "$attrpath")") || true
        done
        [[ -n "${config_post_drv[*]}" ]] || abort

        if [[ "${config_pre_drv[*]}" = "${config_post_drv[*]}" ]]; then
            # unchanged eval
            git-wait add "$fname"
        else
            # config_pre="$( nix-build "${NIX_BUILD_ARGS[@]}" "${config_pre_drv[@]}"  --no-out-link)"
            # config_post="$(nix-build "${NIX_BUILD_ARGS[@]}" "${config_post_drv[@]}" --no-out-link)"
            mkdir -p results-configure/"$attrpath"
            config_pre="$( nix-build "${NIX_BUILD_ARGS[@]}" "${config_pre_drv[@]}"  -o results-configure/"$attrpath"/pre )" || abort
            config_post="$(nix-build "${NIX_BUILD_ARGS[@]}" "${config_post_drv[@]}" -o results-configure/"$attrpath"/post)" || abort

            if diff -q <(cat $config_pre) <(cat $config_post) ; then
                # unchanged configuration artifacts
                git-wait add "$fname"
            else
                diff -u <(cat $config_pre) <(cat $config_post) | delta --paging never
                git-wait restore "$fname"
            fi
        fi
    ) 200>"$flockdir"/"$(sha256sum - <<<"$fname" | cut -d' ' -f1)".lock &

    while [[ $(jobs -p | wc -l) -ge $N_WORKERS ]]; do
        wait -n < <(jobs -p) || true
    done

done < <(list_attrpath_fname_col)
wait
```
And picked with `--patch`.

I then compared `packages.json` from `nix-env ... --meta` to check for eval errors: this is the diff: https://gist.github.com/pbsds/631d39494827f121a0b170e85636a356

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
GitHub: https://github.com/NixOS/nixpkgs/pull/386865
base-commit: 476a8a9af32b94b6b43e7e17231ef566ae61ae0f
