From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x3dh: init at 1.1.0
Date: Wed, 07 May 2025 16:39:16 +0000
Message-ID: <404210.rc2078050916@nixpkgs.nixlore.dev>
In-Reply-To: <404210.patch.7ae41a1d593d@nixpkgs.nixlore.dev>
References: <404210@nixpkgs.nixlore.dev> <404210.patch.7ae41a1d593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404210#discussion_r2078050916
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19106,6 +19106,8 @@ self: super: with self; {
>  
>    x256 = callPackage ../development/python-modules/x256 { };
>  
> +  x3dh = toPythonModule (callPackage ../development/python-modules/x3dh { });

I don't think `toPythonModule` is required since this was neither created with `stdenv.mkDerivation` nor added to `pkgs/by-name` or `all-packages.nix` (see [docs](https://github.com/NixOS/nixpkgs/blob/322bec8709f2d6bd814af022b3ef9b10790cae85/doc/languages-frameworks/python.section.md#topythonmodule-function-topythonmodule-function)):

```suggestion
  x3dh = callPackage ../development/python-modules/x3dh { };
```
