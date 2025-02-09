From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python3Packages.qtile: dbus-next -> dbus-fast"
Date: Sun, 09 Feb 2025 03:04:04 +0000
Message-ID: <380524.patch.81d9f8e16659@nixpkgs.nixlore.dev>
In-Reply-To: <380524@nixpkgs.nixlore.dev>
References: <380524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380524/commits/81d9f8e16659fa54580e5018acc07fd45b099990
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 33a769c951edf6acf646380a3e8f2f3fcd5cc89f.
---
 pkgs/development/python-modules/qtile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index d74d8209786d..570fdbd61eab 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   cairocffi,
-  dbus-fast,
+  dbus-next,
   glib,
   iwlib,
   libcst,
@@ -69,7 +69,7 @@ buildPythonPackage rec {
 
   dependencies = extraPackages ++ [
     (cairocffi.override { withXcffib = true; })
-    dbus-fast
+    dbus-next
     iwlib
     libcst
     mpd2
