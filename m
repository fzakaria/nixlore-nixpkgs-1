From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 17:59:07 +0000
Message-ID: <325540.rc1674439631@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1669890582@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1669890582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674439631
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,6 +29,9 @@
>  
>    metalSupport ? stdenv.isDarwin && stdenv.isAarch64,
>  
> +  # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
> +  nvidiaArch ? "",

> Does Nix know about the host cudaCapabilities (As in which one the host is currently using)?

Nix itself doesn't know CUDA exists, but the user is expected to configure Nixpkgs at import time, like `import <nixpkgs. { config.cudaCapabilities = [ .. .]; }`. By default `cudaCapabilities` will be set to the list of all architectures supported by a particular cudatoolkit release for the platform
