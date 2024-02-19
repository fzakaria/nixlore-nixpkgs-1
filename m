From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-benchmark: fix build with Python 3.12
Date: Mon, 19 Feb 2024 17:29:17 +0000
Message-ID: <289726.rc1494872067@nixpkgs.nixlore.dev>
In-Reply-To: <289726.patch.7a755a67860b@nixpkgs.nixlore.dev>
References: <289726@nixpkgs.nixlore.dev> <289726.patch.7a755a67860b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289726#discussion_r1494872067
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
> @@ -70,18 +80,24 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> +  pytestFlagsArray = [
> +    "-W"
> +    "ignore::DeprecationWarning"
> +  ];
> +
>    disabledTests = [

```suggestion
  disabledTests = lib.optionals (pythonAtLeast "3.11") [
```
