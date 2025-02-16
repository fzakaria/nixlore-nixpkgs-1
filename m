From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Sun, 16 Feb 2025 18:19:03 +0000
Message-ID: <382627.rc1957384142@nixpkgs.nixlore.dev>
In-Reply-To: <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957384142
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -58,11 +60,23 @@
>    xorg,
>    zstd,
>    withAutoSideloading ? false,
> +  withDconf ? lib.meta.availableOn stdenv.hostPlatform dconf,
>    withDocbookDocs ? true,
> -  withGtkDoc ? withDocbookDocs && stdenv.buildPlatform.canExecute stdenv.hostPlatform,
> +  withGlibNetworking ? lib.meta.availableOn stdenv.hostPlatform glib-networking,

Is networking still handled properly without this?
