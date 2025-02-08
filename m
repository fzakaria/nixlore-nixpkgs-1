From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: dbus-next -> dbus-fast
Date: Sat, 08 Feb 2025 10:53:42 +0000
Message-ID: <380314.patch.33a769c951ed@nixpkgs.nixlore.dev>
In-Reply-To: <380314@nixpkgs.nixlore.dev>
References: <380314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380314/commits/33a769c951edf6acf646380a3e8f2f3fcd5cc89f
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the StatusNotifier widget uses dbus-fast now instead of dbus-next
---
 pkgs/development/python-modules/qtile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 570fdbd61eab..d74d8209786d 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   cairocffi,
-  dbus-next,
+  dbus-fast,
   glib,
   iwlib,
   libcst,
@@ -69,7 +69,7 @@ buildPythonPackage rec {
 
   dependencies = extraPackages ++ [
     (cairocffi.override { withXcffib = true; })
-    dbus-next
+    dbus-fast
     iwlib
     libcst
     mpd2
