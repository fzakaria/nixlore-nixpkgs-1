From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2024-07-03
Date: Fri, 05 Jul 2024 07:41:27 +0000
Message-ID: <324341.rc1666451243@nixpkgs.nixlore.dev>
In-Reply-To: <324341.patch.b11e88b3adee@nixpkgs.nixlore.dev>
References: <324341@nixpkgs.nixlore.dev> <324341.patch.b11e88b3adee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324341#discussion_r1666451243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-control-center/default.nix b/pkgs/desktops/gnome/core/gnome-control-center/default.nix
> @@ -155,9 +155,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeCheckInputs = [
>      dbus
> +    python3.pkgs.pygobject3 # for test-networkmanager-service.py
>      python3.pkgs.python-dbusmock
>      setxkbmap
> -    xvfb-run
> +    xorgserver

Add comment it is for Xvfb?

Interestingly, it has been used [since 3.29](https://gitlab.gnome.org/GNOME/gnome-control-center/-/commit/8c9be792f25ce4d636e55d0872944936e45517a4) (PR for dbusmock inclusion pending).
