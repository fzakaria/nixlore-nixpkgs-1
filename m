From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: fix tests and qtile-extras build after cairo update
Date: Thu, 17 Oct 2024 11:04:41 +0000
Message-ID: <349261.patch.fec1fa40f32b@nixpkgs.nixlore.dev>
In-Reply-To: <349261@nixpkgs.nixlore.dev>
References: <349261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349261/commits/fec1fa40f32b5440ad8c530f951c8684cdfc78ab
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 6baaa6c47da2..6769c8fa6efd 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   cairocffi,
   dbus-next,
   glib,
@@ -47,6 +48,14 @@ buildPythonPackage rec {
 
   patches = [
     ./fix-restart.patch # https://github.com/NixOS/nixpkgs/issues/139568
+    (
+      # https://github.com/NixOS/nixpkgs/issues/349241
+      # https://github.com/qtile/qtile/issues/4987
+      fetchpatch {
+        url = "https://github.com/qtile/qtile/pull/4991.patch";
+        hash = "sha256-a9W3nNuPS4TUQHdYJPaEcXEh5Dlx/6K2qTk9R0z91VM=";
+      }
+    )
   ];
 
   postPatch = ''
