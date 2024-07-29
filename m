From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 29 Jul 2024 12:33:13 +0000
Message-ID: <314998.rc1695134012@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1694213422@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1694213422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1695134012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -276,7 +300,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  // lib.optionalAttrs (!toolsOnly) {
> +  # userOnly: There's one qemu-<arch> for every architecture
> +  // lib.optionalAttrs (!toolsOnly && !userOnly) {
>      mainProgram = "qemu-kvm";
> +  }
> +  # userOnly: Only meaningful on linux
> +  // lib.optionalAttrs userOnly {
> +    platforms = lib.platforms.linux;

Generally `platforms` is the list of platforms a package _should_ work on, and `broken` is for where that isn't the case in practice (if anybody cares to set it).
