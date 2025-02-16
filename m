From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 20:29:20 +0000
Message-ID: <379702.rc1957407754@nixpkgs.nixlore.dev>
In-Reply-To: <379702.rc1957377699@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.rc1957377699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957407754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
> @@ -68,31 +72,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ''
> +        patchelf $out/bin/.ares-wrapped \
> +          --add-rpath ${
> +            lib.makeLibraryPath [
> +              librashader
> +              vulkan-loader
> +            ]
> +          }

I think that basically does the same but we do the change via patchelf.
