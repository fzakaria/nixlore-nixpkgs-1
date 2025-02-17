From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Mon, 17 Feb 2025 10:16:45 +0000
Message-ID: <382627.rc1957969394@nixpkgs.nixlore.dev>
In-Reply-To: <382627.rc1957384142@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.rc1957384142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957969394
X-GitHub-Login: alyssais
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

Seems to work — I tested:

```sh
flatpak remote-add flathub-beta https://flathub.org/beta-repo/flathub-beta.flatpakrepo --user
flatpak remote-ls flathub-beta --user
```
