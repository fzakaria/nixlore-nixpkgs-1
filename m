From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:10:28 +0000
Message-ID: <311156.rc1600017046@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600017046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -9,43 +9,32 @@
> [...]
>  , pyqtgraph
>  , visualizationSupport ? false }:
>  
>  buildPythonPackage rec {
>    pname = "binwalk${lib.optionalString visualizationSupport "-full"}";
> -  version = "2.3.4";
> +  version = "2.4.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Could you replace this deprecated parameter with `pyproject` to prevent a legacy build?
Also, we need to add `setuptools` to `build-system`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
