From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 12:57:18 +0000
Message-ID: <295557.rc1527501817@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527494099@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527494099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527501817
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -284,16 +321,15 @@ rec {
>          ${stdenv.cc.libc_dev}/lib/system \
>          libSystem-boot
>  
> -      substituteInPlace libSystem-boot/libSystem.B.tbd \
> -        --replace "/usr/lib/system/" "$PWD/libSystem-boot/system/"
> +      sed -i "s|/usr/lib/system/|$PWD/libSystem-boot/system/|g" libSystem-boot/libSystem.B.tbd

so i moved from `stdenv.mkDerivation` to a plain `derivation` to not get a polluted environment to test and there is not a substitueInPlace available in `derivation`.
