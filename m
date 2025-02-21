From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Fri, 21 Feb 2025 17:17:01 +0000
Message-ID: <371541.rc1965903336@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.b6b0b0911edc@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.b6b0b0911edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1965903336
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beanprice/package.nix b/pkgs/by-name/be/beanprice/package.nix
> @@ -34,6 +35,7 @@ python3Packages.buildPythonApplication rec {
>    pythonImportsCheck = [ "beancount" ];
>  
>    meta = {
> +    broken = lib.versionOlder beancount.version "3";

```suggestion
    broken = lib.versionOlder python3Packages.beancount.version "3";
```
