From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: fix configure
Date: Fri, 10 Jan 2025 23:19:00 +0000
Message-ID: <368874.rc1911668995@nixpkgs.nixlore.dev>
In-Reply-To: <368874.patch.005b23108557@nixpkgs.nixlore.dev>
References: <368874@nixpkgs.nixlore.dev> <368874.patch.005b23108557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368874#discussion_r1911668995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bd/bdfresize/package.nix b/pkgs/by-name/bd/bdfresize/package.nix
> @@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./remove-malloc-declaration.patch ];
> +  patches = [
> +    ./fix-configure.patch
> +    ./remove-malloc-declaration.patch
> +  ];
>  
>    meta = with lib; {

```suggestion
  meta = {
    ...
    badPlatforms = [
      # error: call to undeclared library function 'strcmp' with type 'int (const char *, const char *)';
      # ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      lib.systems.inspect.patterns.isDarwin
    ];
  };
```
