From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtommath: fix cross build
Date: Sun, 05 Jan 2025 21:12:40 +0000
Message-ID: <370328.rc1903340724@nixpkgs.nixlore.dev>
In-Reply-To: <370328.rc1903247824@nixpkgs.nixlore.dev>
References: <370328@nixpkgs.nixlore.dev> <370328.rc1903247824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370328#discussion_r1903340724
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtommath/package.nix b/pkgs/by-name/li/libtommath/package.nix
> @@ -14,21 +14,24 @@ stdenv.mkDerivation rec {
> [...]
> +      CC=${stdenv.cc.targetPrefix}cc \
>        INSTALL_GROUP=$(id -g) \
>        INSTALL_USER=$(id -u))
>    '';
>  
>    makefile = "makefile.shared";
>  
> +  env.CC = "${stdenv.cc.targetPrefix}cc";

I am building on x64 Linux for aarch64 Linux. I think setting env.CC had no effect on libtool, but I will check again.
For my original patch I didn't check clangStdenv.
