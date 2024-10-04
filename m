From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: Fix `installedTests`
Date: Fri, 04 Oct 2024 19:08:48 +0000
Message-ID: <344743.rc1788170285@nixpkgs.nixlore.dev>
In-Reply-To: <344743.rc1777789389@nixpkgs.nixlore.dev>
References: <344743@nixpkgs.nixlore.dev> <344743.rc1777789389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344743#discussion_r1788170285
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

It's been merged, can't fetchpatch it because of conflicts.
