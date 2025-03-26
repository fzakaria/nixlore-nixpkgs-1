From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goobook: move to top-level
Date: Wed, 26 Mar 2025 03:32:42 +0000
Message-ID: <393172.rc2013332692@nixpkgs.nixlore.dev>
In-Reply-To: <393172.patch.ed9a5b9855b1@nixpkgs.nixlore.dev>
References: <393172@nixpkgs.nixlore.dev> <393172.patch.ed9a5b9855b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393172#discussion_r2013332692
X-GitHub-Login: ethancedwards8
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

wouldn't `python3Packages.buildPythonApplication` be better here? (and the rest of the file to use `python3Packages` instead of `python3.pkgs`)
