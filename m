From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyside6: fix eval on linux
Date: Fri, 15 Nov 2024 08:41:35 +0000
Message-ID: <356081.rc1843389029@nixpkgs.nixlore.dev>
In-Reply-To: <356081.rc1843242613@nixpkgs.nixlore.dev>
References: <356081@nixpkgs.nixlore.dev> <356081.rc1843242613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356081#discussion_r1843389029
X-GitHub-Login: emilazy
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

It’s being worked on ^^ https://github.com/NixOS/nixpkgs/issues/205690

Optimistically, we might be able to flip the default for 25.05.
