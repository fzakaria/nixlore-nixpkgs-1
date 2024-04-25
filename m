From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: use makeWrapper to link zoom.us.app into bin/
Date: Thu, 25 Apr 2024 20:16:13 +0000
Message-ID: <304874.rc1580074422@nixpkgs.nixlore.dev>
In-Reply-To: <304874.patch.77cb028921b8@nixpkgs.nixlore.dev>
References: <304874@nixpkgs.nixlore.dev> <304874.patch.77cb028921b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304874#discussion_r1580074422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -151,7 +151,9 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  postFixup = lib.optionalString stdenv.isLinux ''
> +  postFixup =  lib.optionalString stdenv.isDarwin ''
> +      makeWrapper $out/Applications/zoom.us.app/Contents/MacOS/zoom.us $out/bin/zoom

```suggestion
    makeWrapper $out/Applications/zoom.us.app/Contents/MacOS/zoom.us $out/bin/zoom
```
