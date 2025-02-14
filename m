From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fwupd: use writableTmpDirAsHomeHook
Date: Fri, 14 Feb 2025 13:36:13 +0000
Message-ID: <382047.patch.214188ecff13@nixpkgs.nixlore.dev>
In-Reply-To: <382047@nixpkgs.nixlore.dev>
References: <382047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382047/commits/214188ecff138abe133ded41cb25a01340e300bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index a0c065d029c2..280e1dfccc85 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -6,6 +6,7 @@
   lib,
   fetchFromGitHub,
   gi-docgen,
+  writableTmpDirAsHomeHook,
   pkg-config,
   gobject-introspection,
   gettext,
@@ -182,6 +183,9 @@ stdenv.mkDerivation (finalAttrs: {
       vala
       gobject-introspection
       gi-docgen
+
+      # jcat-tool at buildtime requires a home directory
+      writableTmpDirAsHomeHook
     ]
     ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
       mesonEmulatorHook
@@ -287,11 +291,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s/get_option('tests')/false/" plugins/redfish/meson.build
   '';
 
-  preBuild = ''
-    # jcat-tool at buildtime requires a home directory
-    export HOME="$(mktemp -d)"
-  '';
-
   preCheck = ''
     addToSearchPath XDG_DATA_DIRS "${shared-mime-info}/share"
 
