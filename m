From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.zend_test: fix build
Date: Tue, 14 May 2024 16:30:11 +0000
Message-ID: <311686.rc1600336158@nixpkgs.nixlore.dev>
In-Reply-To: <311686.patch.07849edcfa6a@nixpkgs.nixlore.dev>
References: <311686@nixpkgs.nixlore.dev> <311686.patch.07849edcfa6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311686#discussion_r1600336158
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -674,7 +674,11 @@ in {
>            env.NIX_CFLAGS_COMPILE = toString [ "-I../.." "-DHAVE_DOM" ];
>            configureFlags = [ "--with-xsl=${libxslt.dev}" ];
>          }
> -        { name = "zend_test"; }
> +        {
> +          name = "zend_test";
> +          internalDeps = [ php.extensions.dom ];
> +          env.NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";

Adding `buildInputs = [ libxml2 ];` was not enough ?
