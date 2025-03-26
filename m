From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goobook: move to top-level
Date: Wed, 26 Mar 2025 03:58:57 +0000
Message-ID: <393172.rc2013349834@nixpkgs.nixlore.dev>
In-Reply-To: <393172.rc2013332692@nixpkgs.nixlore.dev>
References: <393172@nixpkgs.nixlore.dev> <393172.rc2013332692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393172#discussion_r2013349834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goobook/package.nix b/pkgs/by-name/go/goobook/package.nix
> @@ -1,46 +1,39 @@
> [...]
> -  oauth2client,
> -  setuptools,
> -  pyxdg,
> +  python3,
>  }:
>  
> -buildPythonPackage rec {
> +python3.pkgs.buildPythonApplication rec {

Cross-compilation doesn't work with `python3.pkgs` but I still prefer that because it let's you use `packageOverrides`.
