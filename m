From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gstreamer: use a better libunwind check
Date: Tue, 03 Sep 2024 00:52:46 +0000
Message-ID: <339006.rc1741316576@nixpkgs.nixlore.dev>
In-Reply-To: <339006.patch.52b0b4ef3d2b@nixpkgs.nixlore.dev>
References: <339006@nixpkgs.nixlore.dev> <339006.patch.52b0b4ef3d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339006#discussion_r1741316576
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -21,8 +21,9 @@
>  , buildPackages
>  , withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
>  , libunwind
> -# darwin.libunwind doesn't have pkg-config definitions so meson doesn't detect it.
> -, withLibunwind ? !stdenv.isDarwin && lib.meta.availableOn stdenv.hostPlatform libunwind
> +, withLibunwind ?
> +  lib.meta.availableOn stdenv.hostPlatform libunwind &&
> +    lib.elem "libunwind" libunwind.meta.pkgConfigModules or []

Nit: I find `f x.a or b` to be a really confusing parse, and would prefer parentheses around the relevant subexpression here. (Non‐blocking, will merge soon regardless of any response if you don’t beat me to it.)
