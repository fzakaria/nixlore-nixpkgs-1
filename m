From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nanobind: disable check phase by default
Date: Thu, 27 Mar 2025 12:41:57 +0000
Message-ID: <393250.rc2016493765@nixpkgs.nixlore.dev>
In-Reply-To: <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev> <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250#discussion_r2016493765
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -49,7 +52,12 @@ buildPythonPackage rec {
>  
>    dontUseCmakeBuildDir = true;
>  
> -  preCheck = ''
> +  # nanobind check requires heavy dependencies such as tensorflow
> +  # which are less than ideal to be imported in children packages that
> +  # use it as build-system parameter.
> +  inherit doCheck;

```suggestion
  doCheck = false;
```
