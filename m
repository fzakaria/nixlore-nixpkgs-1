From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: 0.18.0 -> 0.19.0
Date: Sun, 26 Nov 2023 08:34:38 +0000
Message-ID: <269609.rc1405354270@nixpkgs.nixlore.dev>
In-Reply-To: <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
References: <269609@nixpkgs.nixlore.dev> <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269609#discussion_r1405354270
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
> @@ -1,12 +1,14 @@
> -{ lib, python3, fetchPypi, khard, testers }:
> +{ lib, python3, fetchPypi, khard, testers, installShellFiles }:
>  
>  python3.pkgs.buildPythonApplication rec {
> -  version = "0.18.0";
> +  version = "0.19.0";
>    pname = "khard";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Could you please use a parameter, `pyproject`, instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
