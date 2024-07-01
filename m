From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 16:17:36 +0000
Message-ID: <307068.rc1661281587@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661281587
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -228,7 +227,9 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: List
>  
>              file_is_dynamic_executable = is_dynamic_executable(elf)
>  
> -            file_dependencies = map(Path, get_dependencies(elf) + get_dlopen_dependencies(elf))
> +            # Each dependency is represented as a list of permissible sonames.
> +            # .note.dlopen allows for one of several candidate sonames.
> +            file_dependencies = [[Path(soname) for soname in dep] for dep in get_dependencies(elf) + get_dlopen_dependencies(elf)]

```suggestion
            file_dependencies = get_dependencies(elf) + get_dlopen_dependencies(elf)
```
