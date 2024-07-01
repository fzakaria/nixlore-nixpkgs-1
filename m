From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 22:08:02 +0000
Message-ID: <307068.rc1661586386@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661586386
X-GitHub-Login: layus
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

While I do understand the need to move to lists of strings (as the FreeDesktop spec uses lists), this rewrite seems incomplete and bogus to me.

1. The logic around libc_lib has been completely removed. Please re-add it.
2. At this stage, I think it is necessary to introduce two data types for dependencies. Or to split the logic looking for these dependencies. While libc_lib only applies to DT_NEEDED, absolute paths in .note.dlopen are probably not a `continue` but a break.
3. absolute paths should be considered as found. The continue statement doe snot work inside the nested loop over candidates.

Splitting this into subfunctions or methods of the class of each type of dependency may help.
I am not too much into style ultimately. I care more about the logic and it seems this code broke it.
