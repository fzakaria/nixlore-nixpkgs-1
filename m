From: "sudanchapagain" <sudanchapagain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: way-shell
Date: Wed, 24 Jul 2024 05:50:51 +0000
Message-ID: <329583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329583
X-GitHub-Login: sudanchapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A Gnome-like shell for wayland compositors

**Metadata**

* homepage URL: https://github.com/ldelossa/way-shell/
* source URL: https://github.com/ldelossa/way-shell/
* license: gpl2+
* platforms:  linux

---

I have so far done the following, but i just cannot get glib schema file to compile, i tried a lot. The binary itself compiles, but cannot run it as gschema is not available.
```nix
{ stdenv
, lib
, fetchFromGitHub
, pkg-config
, gtk-doc
, glib
, gtk4
, gsettings-desktop-schemas
, wrapGAppsHook4
, dconf
, libadwaita
, gtk4-layer-shell
, power-profiles-daemon
, upower
, wireplumber
, pipewire
, json-glib
, networkmanager
, libpulseaudio
, wayland-protocols
, wayland-utils
, xwayland
}:

stdenv.mkDerivation rec {
  pname = "wayshell";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "ldelossa";
    repo = "way-shell";
    rev = "7c9d9c676914fc7f8df1ef10bf4fbfe70b4fd5bb";
    sha256 = "sha256-pT8e5t3ORlQcawcMhvcpWvBluPmK3tvTbyW/WdFlQPo=";
  };

  nativeBuildInputs = [
    pkg-config
    gtk-doc
    glib
    wrapGAppsHook4
  ];

  buildInputs = [
    libadwaita
    upower
    wireplumber
    json-glib
    networkmanager.dev
    libpulseaudio
    gtk4
    gtk4-layer-shell
    power-profiles-daemon
    gsettings-desktop-schemas
    dconf.lib
    pipewire
    pipewire.dev
    wayland-protocols
    wayland-utils
    xwayland
    glib.dev
  ];
  
  patches = [ ./add-pipewire-include.patch ];

  installPhase = ''
    make install DESTDIR=$out
    mkdir -p $out/share/glib-2.0/schemas
    glib-compile-schemas $out/share/glib-2.0/schemas
  '';

  #  postInstall = ''
  #    glib-compile-schemas $out/share/glib-2.0/schemas
  #  '';
  #make install-gschema DESTDIR=$out/share/glib-2.0/schemas

  # Apparently, No need to set SCHEMADIR explicitly as it likely defaults to share/glib-2.0/schemas

  preFixup = ''
    wrapProgram $out/usr/bin/way-shell \
      --prefix GIO_EXTRA_MODULES : "${dconf}/lib/gio/modules" \
      --prefix XDG_DATA_DIRS : "$out/share" \
      --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
      --prefix GSETTINGS_SCHEMA_DIR : "$out/share" \
      --prefix GSETTINGS_SCHEMAS_PATH : "$out/share/glib-2.0/schemas"
  '';

  meta = with lib; {
    homepage = "https://github.com/ldelossa/way-shell/";
    description = "A Gnome-like shell for wayland compositors";
    mainProgram = "way-shell";
    license = licenses.gpl2;
    platforms = platforms.unix;
  };
}
  ```
  patch file
  ```patch
  diff --git a/Makefile b/Makefile
index a3b6e7d..f7c2d12 100644
--- a/Makefile
+++ b/Makefile
@@ -11,7 +11,8 @@
 # depedency order matters here.
 # Gtk4LayerShell must be linked before any wayland libraries
 DEPS := libadwaita-1 \
-        gtk4-layer-shell-0 \
+        gtk4-layer-shell-0 \
+        libpipewire-0.3 \
        upower-glib \
        wireplumber-0.5 \
        json-glib-1.0 \
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329583
