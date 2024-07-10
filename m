From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.freud: fix build
Date: Wed, 10 Jul 2024 14:02:20 +0000
Message-ID: <326081.rc1672335271@nixpkgs.nixlore.dev>
In-Reply-To: <326081.patch.74ccd6656c68@nixpkgs.nixlore.dev>
References: <326081@nixpkgs.nixlore.dev> <326081.patch.74ccd6656c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326081#discussion_r1672335271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
> @@ -65,25 +66,22 @@ buildPythonPackage rec {
> [...]
> -  checkPhase = ''
> -    runHook preCheck
> -
> -    pytest
> -
> -    runHook postCheck
> +  disabledTests = [
> +  ] ++ lib.optionals stdenv.isAarch64 [

```suggestion
  disabledTests = lib.optionals stdenv.isAarch64 [
```
