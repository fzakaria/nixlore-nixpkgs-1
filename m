From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Wed, 13 Mar 2024 05:56:07 +0000
Message-ID: <291305.rc1522568182@nixpkgs.nixlore.dev>
In-Reply-To: <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1522568182
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nvidia-postFixup = "addOpenGLRunpath $out/bin/nvtop";
> +  libPath = lib.makeLibraryPath [ libdrm ncurses udev ];
> +  drm-postFixup = ''
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}" \
> +      $out/bin/nvtop
> +  '';

Same with this variable.
