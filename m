From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Sun, 11 Feb 2024 14:55:09 +0000
Message-ID: <277565.rc1485609788@nixpkgs.nixlore.dev>
In-Reply-To: <277565.rc1485264118@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.rc1485264118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1485609788
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -20,18 +20,17 @@
>  , vulkan-loader
>  , wayland
>  , wrapQtAppsHook
> -, enableWayland ? true
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +llvmPackages_16.stdenv.mkDerivation (finalAttrs: {

Well, I have few knowledge about the innards of Nixpkgs, but, intuitively, using `llvm16Packages.stdenv` makes the expression less generalist, by pinning a toolchain (and a specific version of that toolchain). It reduces the options and offers no sensible advantage.
I see no reason to do this.
