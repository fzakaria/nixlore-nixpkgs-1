From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:26:28 +0000
Message-ID: <307068.rc1661290811@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661290811
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -247,20 +248,25 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: List
> [...]
> +                rpath.append(found_dependency)
> +                dependencies.append(Dependency(path, candidate, True))
> +                print(f"    {candidate} -> found: {found_dependency}")
> +                break
> +
> +        if found_dependency == None:
> +            dep_name = dep[0] if len(dep) == 1 else "any(%s)" % ", ".join([str(soname) for soname in dep])
> +            dependencies.append(Dependency(path, dep_name, False))

```suggestion
            dependencies.append(Dependency(path, dep_name, found=False))
```
