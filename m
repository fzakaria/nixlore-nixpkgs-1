From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Wed, 25 Sep 2024 06:43:53 +0000
Message-ID: <344325.rc1774596163@nixpkgs.nixlore.dev>
In-Reply-To: <344325.rc1774261731@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.rc1774261731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1774596163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -63,6 +63,11 @@ let
>    GO111MODULE = "on";
>    GOTOOLCHAIN = "local";
>  
> +  # When building PIE binaries for Linux, we must set CGO_ENABLED and enable external linking.
> +  # Otherwise the emitted binary still depends on ld.so but at wrong path
> +  linuxGnuPie = builtins.elem "pie" stdenv.cc.bintools.defaultHardeningFlags

Those are usually set at runtime in shell. There is currently a check for musl that enables pie. Maybe it can also disable pie if it's not in NIX_HARDENING_ENABLE
