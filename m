From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: Fix `installedTests`
Date: Thu, 26 Sep 2024 23:52:32 +0000
Message-ID: <344743.rc1777856909@nixpkgs.nixlore.dev>
In-Reply-To: <344743.rc1777789389@nixpkgs.nixlore.dev>
References: <344743@nixpkgs.nixlore.dev> <344743.rc1777789389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344743#discussion_r1777856909
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -142,6 +144,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    documentFuse = "${placeholder "installedTests"}/libexec/installed-tests/xdg-desktop-portal/test-document-fuse.py";
> +    testPortals = "${placeholder "installedTests"}/libexec/installed-tests/xdg-desktop-portal/test-portals";
> +
> +  in ''
> +    if [ -x '${documentFuse}' ] ; then
> +      wrapGApp '${documentFuse}'
> +      wrapGApp '${testPortals}'
> +      cp -r tests/share/applications $installedTests/share

Had to install to `.../share/applications` now
