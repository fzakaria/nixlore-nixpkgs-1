From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyinstaller: fix darwin build
Date: Sat, 28 Sep 2024 23:20:01 +0000
Message-ID: <345199.rc1779816315@nixpkgs.nixlore.dev>
In-Reply-To: <345199.patch.f11d291c2e43@nixpkgs.nixlore.dev>
References: <345199@nixpkgs.nixlore.dev> <345199.patch.f11d291c2e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345199#discussion_r1779816315
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
> @@ -34,10 +36,11 @@ buildPythonPackage rec {
> [...]
>      altgraph
>      packaging
> +    python312Packages.macholib
>      pyinstaller-hooks-contrib
>    ];
>  
> -  makeWrapperArgs = [
> +  makeWrapperArgs = lib.optionals stdenv.isLinux [

```suggestion
  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
```
