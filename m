From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.nvchecker: set passthru.optional-dependencies
Date: Thu, 21 Mar 2024 08:09:02 +0000
Message-ID: <297257.rc1533400048@nixpkgs.nixlore.dev>
In-Reply-To: <297257.patch.7376f4b1dc20@nixpkgs.nixlore.dev>
References: <297257@nixpkgs.nixlore.dev> <297257.patch.7376f4b1dc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297257#discussion_r1533400048
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11161,7 +11161,12 @@ with pkgs;
>  
>    numberstation = callPackage ../applications/misc/numberstation { };
>  
> -  nvchecker = with python3Packages; toPythonApplication nvchecker;
> +  nvchecker = with python3Packages; toPythonApplication (
> +    nvchecker.overridePythonAttrs (oldAttrs: {
> +      propagatedBuildInputs = oldAttrs.propagatedBuildInputs
> +        ++ lib.flatten (builtins.attrValues oldAttrs.passthru.optional-dependencies);

```suggestion
        ++ lib.flatten (builtins.attrValues oldAttrs.optional-dependencies);
```
ditto
