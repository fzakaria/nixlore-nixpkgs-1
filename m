From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Fri, 27 Oct 2023 11:01:30 +0000
Message-ID: <263711.rc1374409791@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1374327504@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1374327504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1374409791
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -1,5 +1,20 @@
> [...]
> +  Most software will offer ways to compile UEFI software as it was compiled for the host system (not the UEFI host system) which will either confuse nixpkgs, you or will be a hack.
> +
> +  Examples of such software to learn about how they do it are GNU GRUB (GNU-EFI), systemd-boot (elf2efi) and EDK2 firmware (bespoke build scripts)
> +
> +- Nixpkgs cannot know if you have UEFI firmware support or not on your platform beyond what is declared to be supported.
> +
> +  Use `pkgs.stdenv.hostPlatform.hasEfi` to know if it potentially have any form of UEFI support.
> +  Use `pkgs.stdenv.hostPlatform.isEfi` to know if you are building a software to run on the UEFI environment (i.e. without any operating system).

[Where?](https://github.com/NixOS/nixpkgs/blob/b80e6c98e42db3187e8115ec31b3f0f0f5126f0b/lib/systems/inspect.nix)  You just renamed it, so there's no more definition of `isEfi`.
