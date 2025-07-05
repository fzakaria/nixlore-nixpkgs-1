From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 10:11:25 +0000
Message-ID: <371092.rc2187054084@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187026642@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187026642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187054084
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  ];
> +
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +  ];
> +
> +  nativeBuildInputs = [
> +    buildPackages.buildPackages.meson

Using `meson` or `buildPackages.meson` pulls in python3, which has many dependencies that will cause infinite recursions because they do stuff like `stdenv.cc.isGNU`. Using the build machine's meson is fine, this is a freestanding package and meson supports cross natively.

I was gonna make it `pkgsBuildBuild.meson` but forgot. It'd be nicer that way
