From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diebahn: 2.7.1 -> 2.7.2
Date: Wed, 22 Jan 2025 00:05:48 +0000
Message-ID: <375679.patch.543cb13ec33e@nixpkgs.nixlore.dev>
In-Reply-To: <375679@nixpkgs.nixlore.dev>
References: <375679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375679/commits/543cb13ec33eeee0b1bc75e919e179a9fc236c4e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/railway/-/compare/2.7.1...2.7.2

Changelog: https://gitlab.com/schmiddi-on-mobile/railway/-/blob/2.7.2/CHANGELOG.md
---
 pkgs/by-name/di/diebahn/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/diebahn/package.nix b/pkgs/by-name/di/diebahn/package.nix
index 158879695c4b..b658d952e376 100644
--- a/pkgs/by-name/di/diebahn/package.nix
+++ b/pkgs/by-name/di/diebahn/package.nix
@@ -14,6 +14,7 @@
   gdk-pixbuf,
   glib,
   gtk4,
+  openssl,
   libadwaita,
   pango,
   gettext,
@@ -24,19 +25,18 @@
 
 stdenv.mkDerivation rec {
   pname = "diebahn";
-  version = "2.7.1";
+  version = "2.7.2";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "railway";
-    rev = version;
-    hash = "sha256-SLZJiCkHUS2p7cNk3i3yO2c3tWR4T4ch+zJ1iYEkS6E=";
+    tag = version;
+    hash = "sha256-jk2Pn/kqjMx5reMkIL8nLMWMZylwdoVq4FmnzaohnjU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
-    name = "${pname}-${src}";
-    inherit src;
-    hash = "sha256-XYlRm8yqQr9ZNV7jQeuR8kvqFNudUjJlzE6h9X0zq0Y=";
+    inherit pname version src;
+    hash = "sha256-UE+N6cvcWVJTxE8m4hHmBLyd5RBecDQy1kR4zDzPyf0=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
       glib
       gtk4
       libadwaita
+      openssl
       pango
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
