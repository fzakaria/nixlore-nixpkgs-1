From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Thu, 01 Aug 2024 14:40:33 +0000
Message-ID: <314998.rc1700323934@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1694213422@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1694213422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1700323934
X-GitHub-Login: jcaesar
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

I see. Set to `linux ++ freebsd ++ openbsd ++ netbsd` now. I think updating the hostCpuTargets defaults to conditionally include `*-bsd-user` is not worth it, since this is a theoretic exercise.
