From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 09:16:56 +0000
Message-ID: <354936.rc1835634852@nixpkgs.nixlore.dev>
In-Reply-To: <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1835634852
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,55 @@ let
> [...]
> +  withPlacebo = true;
> +  withVulkan = true;
> +  withVaapi = true;
> +  withAmf = true;
> +  withVpl = true;
> +  withMfx = false;
> +  withNvcodec = true;
> +  # --enable-cuda = true; # unfree

```
// non-free, provided by the closed source NVCC compiler from Cuda SDK
--enable-cuda-nvcc       enable Nvidia CUDA compiler [no]

// free, provided by Clang/LLVM compiler
--disable-cuda-llvm      disable CUDA compilation using clang [autodetect]
```
https://github.com/FFmpeg/FFmpeg/blob/7f51cf75c6efb6a358b4cdb683cfbd8370d56a8f/configure#L344-L345
