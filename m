From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kid3: enable build flag WITH_MP4V2
Date: Sat, 24 May 2025 20:22:40 +0000
Message-ID: <405139.rc2105921106@nixpkgs.nixlore.dev>
In-Reply-To: <405139.patch.6181ed5dec60@nixpkgs.nixlore.dev>
References: <405139@nixpkgs.nixlore.dev> <405139.patch.6181ed5dec60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405139#discussion_r2105921106
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
> @@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
>        ]
>      );
>  
> -  cmakeFlags = [ (lib.cmakeFeature "WITH_APPS" apps) ];
> +  cmakeFlags = [
> +    (lib.cmakeFeature "WITH_APPS" apps)
> +    (lib.cmakeFeature "WITH_MP4V2" "ON")

```suggestion
    (lib.cmakeBool "WITH_MP4V2" true)
```
