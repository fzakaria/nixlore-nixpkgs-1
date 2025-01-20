From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Mon, 20 Jan 2025 22:00:28 +0000
Message-ID: <374753.rc1922873312@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1922873312
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  stdenv.mkDerivation rec {
> +    name = "grub2-xen-images";
> +
> +    configs = ./configs;
> +
> +    buildInputs = lib.optional buildPvImage grub2_xen ++ lib.optional buildPvhImage grub2_xen_pvh;
> +
> +    buildCommand =

This really needs to be split into a `{configure,build,install}Phase`. Overriding the Standard Environment `buildCommand` is a really bad idea.
