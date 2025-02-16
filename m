From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 20:24:18 +0000
Message-ID: <379702.rc1957406620@nixpkgs.nixlore.dev>
In-Reply-To: <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957406620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
> @@ -68,31 +72,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  appendRunpaths = [
> -    (lib.makeLibraryPath [
> -      librashader
> -      vulkan-loader
> -    ])
> +  patches = [
> +    ./patches/darwin-build-fixes.patch

```suggestion
    ./darwin-build-fixes.patch
```
we don't need to hide the patches in extra directories
