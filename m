From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unityhub: drop 2019 support to fix build, 3.12.1 -> 3.13.1
Date: Sun, 03 Aug 2025 21:53:26 +0000
Message-ID: <422785.rc2250149021@nixpkgs.nixlore.dev>
In-Reply-To: <422785.patch.b18b32ed5044@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev> <422785.patch.b18b32ed5044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785#discussion_r2250149021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
> @@ -96,17 +96,17 @@ stdenv.mkDerivation rec {
>          xorg.libXcursor
>          glib
>          gdk-pixbuf
> -        libxml2
> +        (libxml2.overrideAttrs rec {

```suggestion
        (libxml2.overrideAttrs (oldAttrs: rec {
```
