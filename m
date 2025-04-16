From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzapojit: drop
Date: Wed, 16 Apr 2025 09:38:59 +0000
Message-ID: <399151.patch.a1a8dc1d2bf1@nixpkgs.nixlore.dev>
In-Reply-To: <399151@nixpkgs.nixlore.dev>
References: <399151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399151/commits/a1a8dc1d2bf1a7ff1ae2eb30f1a704931042b8fb
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzapojit/package.nix | 57 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/li/libzapojit/package.nix

diff --git a/pkgs/by-name/li/libzapojit/package.nix b/pkgs/by-name/li/libzapojit/package.nix
deleted file mode 100644
index ace4b1bbf65f..000000000000
--- a/pkgs/by-name/li/libzapojit/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  intltool,
-  json-glib,
-  librest,
-  libsoup_2_4,
-  gnome,
-  gnome-online-accounts,
-  gobject-introspection,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libzapojit";
-  version = "0.0.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0zn3s7ryjc3k1abj4k55dr2na844l451nrg9s6cvnnhh569zj99x";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    gobject-introspection
-  ];
-  propagatedBuildInputs = [
-    glib
-    json-glib
-    librest
-    libsoup_2_4
-    gnome-online-accounts
-  ]; # zapojit-0.0.pc
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    description = "GObject wrapper for the SkyDrive and Hotmail REST APIs";
-    homepage = "https://gitlab.gnome.org/Archive/libzapojit";
-    license = licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6010ea721ff8..02e8989c36cd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -949,6 +949,7 @@ mapAliases {
   libxplayer-plparser = throw "libxplayer-plparser has been removed as the upstream project was archived"; # Added 2024-12-27
   libyamlcpp = yaml-cpp; # Added 2023-01-29
   libyamlcpp_0_3 = yaml-cpp_0_3; # Added 2023-01-29
+  libzapojit = throw "'libzapojit' has been removed due to lack of upstream maintenance and archival"; # Added 2025-04-16
   licensor = throw "'licensor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
   lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
