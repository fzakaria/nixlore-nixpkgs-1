From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Fri, 16 Aug 2024 13:02:29 +0000
Message-ID: <334996.rc1719812951@nixpkgs.nixlore.dev>
In-Reply-To: <334996.rc1719581245@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.rc1719581245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1719812951
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15392,7 +15392,7 @@ self: super: with self; {
>    tensorflow-bin = callPackage ../development/python-modules/tensorflow/bin.nix {
>      inherit (pkgs.config) cudaSupport;
>      # https://www.tensorflow.org/install/source#gpu
> -    cudaPackages = pkgs.cudaPackages_11;
> +    cudaPackages = pkgs.cudaPackages_12;

Yeah I guess we should ~~get rid of all -bin packages already~~ pin -bin packages to concrete cuda releases
