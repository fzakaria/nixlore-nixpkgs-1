From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 29 Jul 2024 11:46:17 +0000
Message-ID: <314998.rc1695072919@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1694213422@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1694213422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1695072919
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

I'm unsure what that implies. I tried building `pkgsCross.x86_64-{open,free,net}bsd.qemu-user`, but just got stuck on various missing dependencies. I could set this to `with lib.platforms; [ linux freebsd openbsd netbsd ];` or `lib.platforms.unix`, but I cant test it… I did at least update the comment.
