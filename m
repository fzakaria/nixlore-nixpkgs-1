From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mkdocs-autolinks-plugin: init at 0.7.1
Date: Wed, 20 Mar 2024 17:00:07 +0000
Message-ID: <297453.rc1532472652@nixpkgs.nixlore.dev>
In-Reply-To: <297453.patch.c0c089e8c615@nixpkgs.nixlore.dev>
References: <297453@nixpkgs.nixlore.dev> <297453.patch.c0c089e8c615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297453#discussion_r1532472652
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, mkdocs
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mkdocs-autolinks-plugin";
> +  version = "0.7.1";
> +  format = "setuptools";
> +

`mkdocs` itself only supports Python > 3.8. I suggest to limit the package this release as the chance is very low that it will be tested with older releases.

```suggestion
  disabled = pythonOlder "3.8";


```
