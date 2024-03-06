From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Wed, 06 Mar 2024 14:53:51 +0000
Message-ID: <291451.rc1514622287@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511302781@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511302781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1514622287
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +, appimageTools
> +, fetchurl
> +
> +}:
> +appimageTools.wrapType2  rec  {
> +  pname = "zoho-mail";
> +  version = "1.6.1";
> +

Appimages are supposed to have everything they depend on bundled together, but from when I built `clickup` for Nix, I had to include a bunch of stuff to make it actually work with Nix. This was my extrapkgs line when building Clickup from the appimage. To my understanding, the dependencies bundled with the appimage will not work (at all) unless the dependency itself is present in the Nix Environment. For me, clickup failed to load due to a missing shared object from `libxkb`. 
```
extraPkgs = pkgs: with pkgs; [ xorg.libxkbfile alsa-lib dbus-glib gtk3 nss gnused libdbusmenu-gtk3 ];
```
P.S. I copied the entire package.nix file from someone over on reddit.
