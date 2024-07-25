From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Thu, 25 Jul 2024 22:59:13 +0000
Message-ID: <324665.rc1692246391@nixpkgs.nixlore.dev>
In-Reply-To: <324665.patch.ac93a0467d7a@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.patch.ac93a0467d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1692246391
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -37,6 +38,11 @@ rustPlatform.buildRustPackage rec {
>  
>    disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
>  
> +  env = {
> +    LANG = "en_US.UTF-8";
> +    LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";

Ah, I got it!

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L20736-L20744


```suggestion
    LOCALE_ARCHIVE = lib.optionalString (glibcLocale != null) "${glibcLocales}/lib/locale/locale-archive";
```
