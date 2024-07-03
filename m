From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: handle case where ZBOOT EFI stub is the target
Date: Wed, 03 Jul 2024 11:40:29 +0000
Message-ID: <277975.rc1664052128@nixpkgs.nixlore.dev>
In-Reply-To: <277975.patch.16e8400968a1@nixpkgs.nixlore.dev>
References: <277975@nixpkgs.nixlore.dev> <277975.patch.16e8400968a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277975#discussion_r1664052128
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -121,6 +121,7 @@ let
>          pahole
>          perl
>          elfutils
> +        hexdump

I tried building `vmlinuz.efi` on aarch64. This is actually wrong here since it needs to be put in `nativeBuildInputs`.
