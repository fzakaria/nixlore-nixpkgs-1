From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Mon, 27 Jan 2025 13:54:01 +0000
Message-ID: <365953.rc1930566324@nixpkgs.nixlore.dev>
In-Reply-To: <365953.rc1920138249@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev> <365953.rc1920138249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#discussion_r1930566324
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -55,7 +55,8 @@ let
>    ];
>  in
>  stdenv.mkDerivation {
> -  name = "broadcom-sta-${version}-${kernel.version}";

I like that convention, and it's going to be actually true -- the version is a tuple of the package's version and the kernel for which it's intended. Now that #234651 has landed, we could even encode that in a kernel-specific `mkDerivation`.
