From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vector: skip failing tests
Date: Fri, 04 Jul 2025 12:10:09 +0000
Message-ID: <422373.rc2185201047@nixpkgs.nixlore.dev>
In-Reply-To: <422373.patch.7c250bf676fb@nixpkgs.nixlore.dev>
References: <422373@nixpkgs.nixlore.dev> <422373.patch.7c250bf676fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422373#discussion_r2185201047
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
> @@ -59,7 +59,19 @@ buildPythonPackage rec {
>    __darwinAllowLocalNetworking = true;
>  
>    disabledTests =
> -    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    [
> +      # AssertionErrors in math tests

```suggestion
      # AssertionErrors in sympy tests
```
