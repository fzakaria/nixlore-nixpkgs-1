From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: fix darwin build
Date: Mon, 11 Dec 2023 10:52:55 +0000
Message-ID: <273421.rc1422294322@nixpkgs.nixlore.dev>
In-Reply-To: <273421.patch.634efac01469@nixpkgs.nixlore.dev>
References: <273421@nixpkgs.nixlore.dev> <273421.patch.634efac01469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273421#discussion_r1422294322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41394,7 +41394,9 @@ with pkgs;
>  
>    wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
>  
> -  wamr = callPackage ../development/interpreters/wamr { };
> +  wamr = callPackage ../development/interpreters/wamr {
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> +  };

```suggestion
  wamr = darwin.apple_sdk_11_0.callPackage ../development/interpreters/wamr { };
```
this defaults to stdenv on linux and uses the correct sdks
