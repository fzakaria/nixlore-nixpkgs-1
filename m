From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Fri, 22 Nov 2024 16:51:12 +0000
Message-ID: <344225.rc1854281477@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852970288@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852970288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1854281477
X-GitHub-Login: pluiedev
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

We removed the JRE-only builds from Nixpkgs a while back as a part of an overall refactor. OpenJDK is preferred since it's something that we built ourselves, rather than Temurin which is a prebuilt, binary-only distribution, and that it's the generic "baseline" for Java packages in Nixpkgs — if there's no special requirements then Nixpkgs packages should always use OpenJDK
