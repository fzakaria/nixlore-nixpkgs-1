From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.4 -> 4.8.11
Date: Thu, 01 Aug 2024 04:18:46 +0000
Message-ID: <298393.rc1699380366@nixpkgs.nixlore.dev>
In-Reply-To: <298393.rc1684095473@nixpkgs.nixlore.dev>
References: <298393@nixpkgs.nixlore.dev> <298393.rc1684095473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298393#discussion_r1699380366
X-GitHub-Login: luizirber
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

Moved back into package, followed the example from [renovate](https://github.com/NixOS/nixpkgs/blob/1e4d24952a0671a849ad5d61bcead24e2c398458/pkgs/by-name/re/renovate/package.nix#L17-L21)
