From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Thu, 18 Jul 2024 00:03:19 +0000
Message-ID: <307068.rc1681910673@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.80be92660efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1681910673
X-GitHub-Login: benaryorg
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

I've seen that phrasing twice now, and so far all I could find was systemd documenting this and referring to the owner of the section header(?) as "FreeDesktop.org". Does anyone have any information on whether this is actually a FreeDesktop standard, because if I'm not mistaken systemd is neither under the freedesktop umbrella (they have moved elsewhere AFAIK), nor is any of this [listed in the FDO specs](https://www.freedesktop.org/wiki/Specifications/) (unless I just fail to see it right now).

This isn't a blocker or anything, I'm just curious. And if it happens to not be an actual FreeDesktop standard, could we please not call it that, and otherwise referring to the actual standard in question (rather than to a systemd related website) would be cool I guess?
