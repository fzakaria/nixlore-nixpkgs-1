From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Tue, 19 Mar 2024 14:16:44 +0000
Message-ID: <291305.rc1530464297@nixpkgs.nixlore.dev>
In-Reply-To: <291305.rc1530357316@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.rc1530357316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1530464297
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,90 @@
> [...]
> +    hash = "sha256-MkkBY2PR6FZnmRMqv9MWqwPWRgixfkUQW5TWJtHEzwA=";
> +  };
> +
> +  cmakeFlags = with lib.strings; [
> +    "-DBUILD_TESTING=ON"
> +    "-DUSE_LIBUDEV_OVER_LIBSYSTEMD=ON"
> +    (cmakeBool "AMDGPU_SUPPORT" amd)
> +    (cmakeBool "NVIDIA_SUPPORT" amd)

Fixed, thanks!
