From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Wed, 31 Jan 2024 01:08:42 +0000
Message-ID: <285118.rc1472187082@nixpkgs.nixlore.dev>
In-Reply-To: <285118.patch.4c947c733744@nixpkgs.nixlore.dev>
References: <285118@nixpkgs.nixlore.dev> <285118.patch.4c947c733744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118#discussion_r1472187082
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/netsurf/browser.nix b/pkgs/applications/networking/browsers/netsurf/browser.nix
> @@ -103,8 +107,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env.NIX_CFLAGS_COMPILE = "-fcommon";
>  
> +  CFLAGS = lib.optionalString stdenv.isDarwin "-D_DARWIN_C_SOURCE";

```suggestion
  env.CFLAGS = lib.optionalString stdenv.isDarwin "-D_DARWIN_C_SOURCE";
```
