From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Fri, 22 Nov 2024 16:21:57 +0000
Message-ID: <344225.rc1854217121@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852970288@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852970288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1854217121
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

It does not need to be temurin. My reasoning was that `temurin-jre-bin-17` is 136MB as opposed to `openjdk17` which is 470MB. Makes sense, since it is just the runtime as opposed to an sdk.

Probably there is a way to take only the jre from openjdk? When looking through nixpkgs I only found `jre17_minimal` as a potential candidate, but I was not sure what `minimal` implied. And sure enough, it does not run with `jre17_minimal`. Thus I just went for temurin.
