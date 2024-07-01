From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 15:59:57 +0000
Message-ID: <307068.rc1661262501@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1661262501
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -204,7 +228,7 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: List
>  
>              file_is_dynamic_executable = is_dynamic_executable(elf)
>  
> -            file_dependencies = map(Path, get_dependencies(elf))
> +            file_dependencies = map(Path, get_dependencies(elf) + get_dlopen_dependencies(elf))

Based on this usecase, it looks like the `get_dependencies` and `get_dlopen_dependencies` functions wanted to return `list[Path]`, not `list[str]`.
