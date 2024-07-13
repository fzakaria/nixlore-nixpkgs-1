From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptyxis: 46.4 -> 46.5
Date: Sat, 13 Jul 2024 07:22:28 +0000
Message-ID: <326748.patch.78deba053925@nixpkgs.nixlore.dev>
In-Reply-To: <326748@nixpkgs.nixlore.dev>
References: <326748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326748/commits/78deba053925ccaa475d78e211091f9a12b98201
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptyxis/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pt/ptyxis/package.nix b/pkgs/by-name/pt/ptyxis/package.nix
index 6c08b924f8cd..cee003e5f7d9 100644
--- a/pkgs/by-name/pt/ptyxis/package.nix
+++ b/pkgs/by-name/pt/ptyxis/package.nix
@@ -15,18 +15,19 @@
 }:
 
 let
-  version = "46.4";
+  version = "46.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "chergert";
     repo = "ptyxis";
     rev = version;
-    hash = "sha256-FIq05EDOEi0qx6s5i5a2T9bacVUMQWe0nl6xUp6CY1s=";
+    hash = "sha256-PHjQJEM0W26ZpzW//+gsYCCq0lcikWh0707kDXxryAo=";
   };
 
   vte-gtk4-patched = vte-gtk4.overrideAttrs (prev: {
     patches = (prev.patches or [ ]) ++ [
+      "${src}/build-aux/0001-a11y-implement-GtkAccessibleText.patch"
       "${src}/build-aux/0001-add-notification-and-shell-precmd-preexec.patch"
     ];
   });
