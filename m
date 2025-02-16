From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 17:42:18 +0000
Message-ID: <379702.rc1957377699@nixpkgs.nixlore.dev>
In-Reply-To: <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957377699
X-GitHub-Login: illdefined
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

I have successfully used forced compile‐time linking against libraries loaded with `dlopen()`: https://github.com/NixOS/nixpkgs/pull/375029/commits/3b14303c5955c413cb7ad942b8c4e68b60146d43#diff-4bb540a8ffe2b955d9b57eae3693ec90974a41c764d1176d2bc4388f2fb602a2R149

Just as a hint – I don’t know if this would even work in this case.
