From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] SDL2: 2.30.6 -> 2.30.9
Date: Tue, 10 Sep 2024 15:52:37 +0000
Message-ID: <340077.rc1752239270@nixpkgs.nixlore.dev>
In-Reply-To: <340077.patch.a783e6addd80@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev> <340077.patch.a783e6addd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077#discussion_r1752239270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
> @@ -160,15 +159,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    configureFlags =
>      [ "--disable-oss" ]
>      ++ lib.optional (!x11Support) "--without-x"
>      ++ lib.optional alsaSupport "--with-alsa-prefix=${alsa-lib.out}/lib"
>      ++ lib.optional stdenv.hostPlatform.isWindows "--disable-video-opengles"
>      ++ lib.optional stdenv.isDarwin "--disable-sdltest";
>  
> +  dontDisableStatic = if withStatic then 1 else 0;

Isn't nix converting this truthy, so we can do

```suggestion
  dontDisableStatic = withStatic;
```
