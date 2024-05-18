From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pywal16: init at 3.5.3
Date: Sat, 18 May 2024 23:25:42 +0000
Message-ID: <312684.rc1605911111@nixpkgs.nixlore.dev>
In-Reply-To: <312684.patch.6f718b9259da@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev> <312684.patch.6f718b9259da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684#discussion_r1605911111
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  swww, #feh
> +  ...
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "pywal16";
> +  version = "3.5.3";
> +  format = "setuptools";

```suggestion
{ lib,
  buildPythonPackage,
  fetchPypi,
  imagemagick,
  swww, #feh
  ...
}:

buildPythonPackage rec {
  pname = "pywal16";
  version = "3.5.3";
  format = "setuptools";
```

Packages in `python-modules` should get called as `pkgs.python3.pkgs.callPackage`, and thus should take anything from the `python3.pkgs` scope as arguments directly. You can look at the other pywal package for an example: https://github.com/NixOS/nixpkgs/blob/b7d845292c304e026d86097e6d07409070e80dcc/pkgs/development/python-modules/pywal/default.nix
