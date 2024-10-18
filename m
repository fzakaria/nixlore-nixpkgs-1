From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: restore sfm module
Date: Fri, 18 Oct 2024 23:20:08 +0000
Message-ID: <349383.rc1807088385@nixpkgs.nixlore.dev>
In-Reply-To: <349383.patch.029555ec8d58@nixpkgs.nixlore.dev>
References: <349383@nixpkgs.nixlore.dev> <349383.patch.029555ec8d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349383#discussion_r1807088385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -401,6 +403,8 @@ effectiveStdenv.mkDerivation {
>      pythonPackages.pip
>      pythonPackages.wheel
>      pythonPackages.setuptools
> +  ] ++ optionals (enablePython && effectiveStdenv.hostPlatform == effectiveStdenv.buildPlatform) [
> +    pythonPackages.pythonImportsCheckHook
>    ] ++ optionals enableCuda [

```suggestion
  ] ++ optionals enablePython ([
    pythonPackages.pip
    pythonPackages.wheel
    pythonPackages.setuptools
  ] ++ optionals (effectiveStdenv.hostPlatform == effectiveStdenv.buildPlatform) [
    pythonPackages.pythonImportsCheckHook
  ]) ++ optionals enableCuda [
```
