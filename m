From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Fri, 29 Nov 2024 12:01:35 +0000
Message-ID: <344225.rc1863421779@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852970288@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852970288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1863421779
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  copyDesktopItems,
> +  fetchurl,
> +  makeDesktopItem,
> +  makeWrapper,
> +  stdenv,
> +  temurin-jre-bin-17,

I have tried using this, however it did not even open. after adding some more modules, I got it to open at least a graphical window, but it would still give an error within the window.

I ended up using `jre17_minimal.override { modules = [ "java.base" "java.logging" "java.desktop" "java.xml" "java.sql" ]; }`, which got it to actually present a graphical window. It still gives the following internal error: `java.lang.NoClassDefFoundError: javax/management/NotificationListener`.

Point is: I do not think it is worth fiddling with this, because chances are I am going to miss adding at least one important java module. I do not think this is worth it.
