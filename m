From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Sun, 03 Mar 2024 17:32:18 +0000
Message-ID: <292148.rc1510337203@nixpkgs.nixlore.dev>
In-Reply-To: <292148.patch.871020cad189@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev> <292148.patch.871020cad189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#discussion_r1510337203
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -113,7 +115,7 @@ in stdenv.mkDerivation rec {
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \

Also add the following to accommodate gtk4 support
```
--add-flags --gtk-version=${lib.versions.major gtk.version}
```
