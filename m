From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyside6: fix eval on linux
Date: Fri, 15 Nov 2024 06:22:31 +0000
Message-ID: <356081.rc1843242613@nixpkgs.nixlore.dev>
In-Reply-To: <356081.patch.cb953320bbed@nixpkgs.nixlore.dev>
References: <356081@nixpkgs.nixlore.dev> <356081.patch.cb953320bbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356081#discussion_r1843242613
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -31,15 +31,18 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> +      llvmPackages.llvm
> +      llvmPackages.libclang
> +      python.pkgs.qt6.qtbase
> +      python.pkgs.ninja
> +      python.pkgs.packaging
> +      python.pkgs.setuptools
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin [

Shouldn't be a list, right?
