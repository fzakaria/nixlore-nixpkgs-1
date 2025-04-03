From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] gscrabble: don't use python3Packages for dependencies
Date: Thu, 03 Apr 2025 15:25:05 +0000
Message-ID: <395785.patch.08739912ce95@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/08739912ce9554bc0202f9ae18abba5ab2a14292
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gscrabble/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
index f9ee4c923387..6bef397e3b1c 100644
--- a/pkgs/games/gscrabble/default.nix
+++ b/pkgs/games/gscrabble/default.nix
@@ -6,7 +6,8 @@
   wrapGAppsHook3,
   gst_all_1,
   gobject-introspection,
-  python3Packages,
+  gst-python,
+  pygobject3,
   adwaita-icon-theme,
 }:
 
@@ -37,7 +38,7 @@ buildPythonApplication {
     gtk3
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     gst-python
     pygobject3
   ];
