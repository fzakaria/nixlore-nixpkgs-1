From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: pin pypdf2 version
Date: Wed, 27 Nov 2024 11:14:23 +0000
Message-ID: <357570.rc1860475288@nixpkgs.nixlore.dev>
In-Reply-To: <357570.patch.1588793de6e8@nixpkgs.nixlore.dev>
References: <357570@nixpkgs.nixlore.dev> <357570.patch.1588793de6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357570#discussion_r1860475288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krop/package.nix b/pkgs/by-name/kr/krop/package.nix
> @@ -1,6 +1,32 @@
> [...]
> +  ghostscript,
> +  qt5,
> +  fetchPypi,
> +}:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  localPython = python3.override {

```suggestion
  py = python3.override {
```
nit: we normally name this like that
