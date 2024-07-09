From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Tue, 09 Jul 2024 14:36:44 +0000
Message-ID: <325540.rc1670645283@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1669890582@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1669890582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1670645283
X-GitHub-Login: 4evy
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

> Similarly, the march/mtune could be configured using stdenv.hostPlatform 

Good catch, I added logic to determine which march to use at eval time, thus it's not needed to be passed manually by the user anymore.

I also did a bit of research and turns out `mtune` is not used on Apple Silicon but rather it `-mcpu=native` is used instead.
