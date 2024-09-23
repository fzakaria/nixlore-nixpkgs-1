From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Mon, 23 Sep 2024 04:52:00 +0000
Message-ID: <343821.rc1770769335@nixpkgs.nixlore.dev>
In-Reply-To: <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev> <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#discussion_r1770769335
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable-homoglyphs/default.nix b/pkgs/development/python-modules/confusable-homoglyphs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  kebabToSnake = str: builtins.replaceStrings [ "-" ] [ "_" ] str;
> +in
> +buildPythonPackage rec {
> +  pname = "confusable-homoglyphs";
> +  version = "3.3.1";

```suggestion
  version = "3.3.1";
  pyproject = true;
```
Please add `pyproject = true;` to avoid the legacy setuptools build.

>  When unset, the legacy setuptools hooks are used for backwards compatibility.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
