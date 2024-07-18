From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Thu, 18 Jul 2024 03:56:09 +0000
Message-ID: <307068.rc1682076097@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1681910673@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1681910673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1682076097
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -38,21 +40,42 @@ def is_dynamic_executable(elf: ELFFile) -> bool:
> [...]
>  
>  
> -def get_rpath(elf: ELFFile) -> List[str]:
> +def get_dlopen_dependencies(elf: ELFFile) -> list[list[Path]]:
> +    """
> +    Extracts dependencies from the `.note.dlopen` section.
> +    This is a FreeDesktop standard to annotate binaries with libraries that it may `dlopen`.
> +    See https://systemd.io/ELF_DLOPEN_METADATA/

Hm, interesting. systemd calls it a FDO owned thing. In their documentation on their site, the documentation for the section header has this:

```
Owner: `FDO` (FreeDesktop.org)
```
