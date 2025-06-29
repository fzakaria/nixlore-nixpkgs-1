From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_packet:_0.5.1_=E2=86=92_0.5.3?=
Date: Sun, 29 Jun 2025 15:15:25 +0000
Message-ID: <421020.patch.28382768e17b@nixpkgs.nixlore.dev>
In-Reply-To: <421020@nixpkgs.nixlore.dev>
References: <421020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421020/commits/28382768e17b8e43779a969e33f87fb3b8a87eb2
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nozwock/packet/compare/0.5.1...0.5.3
---
 .../pa/packet/nautilus-extension-locale.patch | 26 -------------------
 pkgs/by-name/pa/packet/package.nix            |  9 ++-----
 2 files changed, 2 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/pa/packet/nautilus-extension-locale.patch

diff --git a/pkgs/by-name/pa/packet/nautilus-extension-locale.patch b/pkgs/by-name/pa/packet/nautilus-extension-locale.patch
deleted file mode 100644
index a667c9e35d0f..000000000000
--- a/pkgs/by-name/pa/packet/nautilus-extension-locale.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/data/resources/plugins/meson.build b/data/resources/plugins/meson.build
-index ac60edd..9e055b8 100644
---- a/data/resources/plugins/meson.build
-+++ b/data/resources/plugins/meson.build
-@@ -1,6 +1,7 @@
- plugins_conf = configuration_data()
- plugins_conf.set('APP_ID', application_id)
- plugins_conf.set('LOCALE_DOMAIN', gettext_package)
-+plugins_conf.set('LOCALE_DIR', localedir)
- 
- configure_file(
-   input: 'packet_nautilus.py.in',
-diff --git a/data/resources/plugins/packet_nautilus.py.in b/data/resources/plugins/packet_nautilus.py.in
-index 9c5e71e..7288ee9 100755
---- a/data/resources/plugins/packet_nautilus.py.in
-+++ b/data/resources/plugins/packet_nautilus.py.in
-@@ -23,7 +23,8 @@ def log(*vals: Any):
- # TODO: Maybe have a separate gettext package for plugin scripts that gets
- # copied over alongside the script. Seems more robust?
- def init_i18n() -> gettext.NullTranslations | gettext.GNUTranslations:
--    locale_dirs: List[Path | None] = [None]  # None for system default locale dir
-+    # `None` is for system default locale dir
-+    locale_dirs: List[Path | None] = [None, Path("@LOCALE_DIR@")]
-     (lang, enc) = locale.getlocale()
- 
-     flatpak_info = None
diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
index bf69a22e063c..08c4ce6fce25 100644
--- a/pkgs/by-name/pa/packet/package.nix
+++ b/pkgs/by-name/pa/packet/package.nix
@@ -24,20 +24,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "packet";
-  version = "0.5.1";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "nozwock";
     repo = "packet";
     tag = finalAttrs.version;
-    hash = "sha256-MZdZf4fLtUd30LncPLVkcNdjuzw+Wi33A1MJqQbEurk=";
+    hash = "sha256-zR2WZER49xsxaiZbFGFOukHE3w0odxVi9WJTI4FSWJ0=";
   };
 
-  patches = [
-    # let nautilus find the locale directory
-    ./nautilus-extension-locale.patch
-  ];
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-ODrM8oGQpi+DpG4YQYibtVHbicuHOjZAlZ1wW2Gulec=";
