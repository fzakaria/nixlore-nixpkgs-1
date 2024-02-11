From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Sun, 11 Feb 2024 17:37:34 +0000
Message-ID: <287633.rc1485634557@nixpkgs.nixlore.dev>
In-Reply-To: <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1485634557
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
>      '') {};
>    };
>  
> +  envvars = {
> +    export ? false
> +  , listToStringSep ? ","
> +  , listToStringFn ? lib.concatStringsSep listToStringSep

`listToStringSep` sounds like it takes a function, and actually it could be a function taking the attribute name as an argument.
I only understood it after reading the next two arguments.

I'd say something like this would be sufficient, but also consider adding the attribute name as an argument to both. An `Fn` suffix is not needed, and most higher order functions don't have it, so it's a bit unexpected.
```suggestion
  , listSep ? ","
  , listToString ? lib.concatStringsSep listSep
```
