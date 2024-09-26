From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: Fix `installedTests`
Date: Thu, 26 Sep 2024 23:46:58 +0000
Message-ID: <344743.rc1777853991@nixpkgs.nixlore.dev>
In-Reply-To: <344743.rc1777789389@nixpkgs.nixlore.dev>
References: <344743@nixpkgs.nixlore.dev> <344743.rc1777789389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344743#discussion_r1777853991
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

Hmm now it simply doesn't work and doesn't detect the files even though the share is listed and contains thefiles

```
vm-test-run-xdg-desktop-portal> # xdg-desktop-portal-DEBUG: Setting XDG_DATA_DIRS to /nix/store/18anzwnlkpl348yg1j94hikywc39kaah-xdg-desktop-portal-1.18.4/share:/nix/store/99kdsvjp77yv0yxs9wzpn8x227j7d1zc-gsettings-desktop-schemas-46.0/share/gsettings-sche
mas/gsettings-desktop-schemas-46.0:/nix/store/nzll3s1gzpmqiij4vyanpnpybryx8i0f-gtk+3-3.24.43/share/gsettings-schemas/gtk+3-3.24.43:/nix/store/fm8lwmakyhk770r9vc6db4bf68mcm88g-pipewire-1.2.3/share/gsettings-schemas/pipewire-1.2.3:/nix/store/j6s741bjd5wl3pa5
lwq5j7lg0s83z0fg-xdg-desktop-portal-1.18.4-installedTests/share/installed-tests/xdg-desktop-portal/share:/root/.nix-profile/share:/nix/profile/share:/root/.local/state/nix/profile/share:/etc/profiles/per-user/root/share:/nix/var/nix/profiles/default/share:
/run/current-system/sw/share:/usr/local/share/:/usr/share/
```
