From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:53:51 +0000
Message-ID: <307068.rc1676926575@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1661576605@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1661576605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676926575
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -38,21 +40,42 @@ def is_dynamic_executable(elf: ELFFile) -> bool:
> [...]
>  
> -def get_rpath(elf: ELFFile) -> List[str]:
> +def get_dlopen_dependencies(elf: ELFFile) -> list[list[Path]]:
> +    """
> +    Extracts dependencies from the .note.dlopen section, which is used by
> +    systemd to store the list of libraries that are opened with dlopen.
> +    https://systemd.io/ELF_DLOPEN_METADATA/
> +    """

Agree with this edit from @layus.
