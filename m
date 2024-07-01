From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 22:40:44 +0000
Message-ID: <307068.rc1661605893@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1661586386@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1661586386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661605893
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -223,24 +246,24 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: List
> [...]
> +                dependencies.append(Dependency(path, candidate, found=True))
> +                print(f"    {candidate} -> found: {found_dependency}")
> +                break
> +
> +        if found_dependency is None:
> +            dep_name = dep[0] if len(dep) == 1 else f"any({', '.join(map(str, dep))})"
> +            dependencies.append(Dependency(path, dep_name, found=False))
> +            print(f"    {dep_name} -> not found!")

@layus So, the reason for the removal of the glibc thing was because `glibc` was being removed from the rpath of `systemd` binaries altogether, even when they had `DT_NEEDED` dependencies on it. This resulted in e.g. `/nix/store/yggl0850psl4anbavqqfg5hgpdsc2196-extra-utils/bin/udevadm: error while loading shared libraries: libacl.so.1: cannot open shared object file: No such file or directory`

It seemed odd to me, and I wasn't sure why `glibc` was being excluded in the first place. Running builds for my systems on hydra, however, I am now seeing at least a symptom of why:

```
auto-patchelf: 9 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/elf/testdata/gcc-amd64-linux-exec
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/line-gcc-zstd.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/line-gcc-dwarf5.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/ranges.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/typedef.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/line-clang-dwarf5.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/line-gcc.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/line-clang.elf
error: auto-patchelf could not satisfy dependency libc.so.6 wanted by /nix/store/rb3vfzranc26i7fk24ikm6v6lzg7v9cz-go-1.21.0-linux-amd64-bootstrap/share/go/src/debug/dwarf/testdata/split.elf
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

The odd bit is that this seems only relevant to the debug files; which is extra odd because systemd uses `separateDebugInfo` and the debug files for it don't have this problem.

Can you explain the logic for this `glibc` exclusion? It's very confusing to me.  And the consequence of failing to find `libacl.so.1` (and probably others) for systemd binaries is rather critical.
