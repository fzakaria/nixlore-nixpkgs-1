From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Fri, 16 May 2025 18:12:11 +0000
Message-ID: <399271.rc2093491359@nixpkgs.nixlore.dev>
In-Reply-To: <399271.rc2093434676@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.rc2093434676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2093491359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [
> +    libepoxy
> +    gtk4
> +    glib
> +    gtk3

- Looks like it is missing `wayland-protocols` and some other libraries.
- wayland-scanner is build-time dependency so it belongs to `nativeBuildInputs` (this would cause issues during cross-compilation)
  - which also requires `pkg-config` in `depsBuildBuild`
  - enabled `strictDeps` to enforce this requirement
- `gtk4` is included in public headers so it should be propagated (though it does not matter much, as all GTK applications will include it explictly).
- You are duplicating wlroots in cambalache because the project incorrectly adds it to `Requires` field of pkg-config file
	- Until that is fixed you can propagate it.
  - I opened https://gitlab.gnome.org/jpu/casilda/-/merge_requests/7, which will remove the need to propagation.

You can apply the following patch to fix these:

```patch
diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
index 1719df0c8b7f..0e10ba9b654e 100644
--- a/pkgs/by-name/ca/cambalache/package.nix
+++ b/pkgs/by-name/ca/cambalache/package.nix
@@ -18,10 +18,6 @@
   webkitgtk_4_1,
   webkitgtk_6_0,
   nix-update-script,
-  libepoxy,
-  wayland-scanner,
-  wlroots_0_18,
-  libxkbcommon,
   casilda,
 }:
 
@@ -64,10 +60,6 @@ python3.pkgs.buildPythonApplication rec {
     # For extra widgets support.
     libadwaita
     libhandy
-    libepoxy
-    wayland-scanner
-    wlroots_0_18
-    libxkbcommon
     casilda
   ];
 
diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
index 05c214afd846..0f8dc187ac43 100644
--- a/pkgs/by-name/ca/casilda/package.nix
+++ b/pkgs/by-name/ca/casilda/package.nix
@@ -7,9 +7,10 @@
   pkg-config,
   gobject-introspection,
   glib,
-  gtk3,
   gtk4,
+  wayland-protocols,
   libepoxy,
+  wayland,
   wayland-scanner,
   wlroots_0_18,
   libxkbcommon,
@@ -19,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "casilda";
   version = "0.2.0-unstable-2025-03-24";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jpu";
@@ -27,23 +30,33 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2X4syV9p2LdavkC4QZd2W5O57h3uWHobsx5E5cRr/xU=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     gobject-introspection
+    wayland-scanner
   ];
 
   buildInputs = [
     libepoxy
-    gtk4
     glib
-    gtk3
-    wayland-scanner
-    wlroots_0_18
+    wayland-protocols
+    wayland # for wayland-server
     libxkbcommon
   ];
 
+  propagatedBuildInputs = [
+    gtk4
+    wlroots_0_18 # todo: move to buildInputs after https://gitlab.gnome.org/jpu/casilda/-/merge_requests/7
+  ];
+
+  strictDeps = true;
+
   meta = {
     homepage = "https://gitlab.gnome.org/jpu/casilda";
     description = "Simple Wayland compositor widget for Gtk 4 which can be used to embed other processes windows in Gtk 4 application";
```
