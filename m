From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.4 -> 4.8.11
Date: Fri, 19 Jul 2024 09:14:48 +0000
Message-ID: <298393.rc1684095473@nixpkgs.nixlore.dev>
In-Reply-To: <298393@nixpkgs.nixlore.dev>
References: <298393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298393#discussion_r1684095473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14387,7 +14387,11 @@ self: super: with self; {
>  
>    soupsieve = callPackage ../development/python-modules/soupsieve { };
>  
> -  sourmash = callPackage ../development/python-modules/sourmash { };
> +  sourmash = callPackage ../development/python-modules/sourmash {
> +    stdenv = if pkgs.stdenv.isDarwin then pkgs.overrideSDK pkgs.stdenv {
> +      darwinMinVersion = "10.14";
> +    } else pkgs.stdenv;

```suggestion
    stdenv = if stdenv.isDarwin then overrideSDK stdenv {
      darwinMinVersion = "10.14";
    } else stdenv;
```

Also I would rather move it inside the file, so that we don't forget about it.
