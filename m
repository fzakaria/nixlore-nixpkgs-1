From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 07:43:55 +0000
Message-ID: <354936.rc1835612389@nixpkgs.nixlore.dev>
In-Reply-To: <354936.rc1835611194@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.rc1835611194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1835612389
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,23 @@ let
> [...]
>      hash = "sha256-cqyXQNx65eLEumOoSCucNpAqShMhiPqzsKc/GjKKQOA=";
>    };
> +
> +  # jellyfin-ffmpeg needs OpenCL or CUDA (depending on the GPU) for fully
> +  # HW-accelerated video transcoding
> +  # https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1837900239
> +  withOpencl = true;
> +  withCudaLLVM = true;

https://github.com/NixOS/nixpkgs/pull/354937
