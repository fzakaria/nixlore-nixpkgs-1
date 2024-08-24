From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm-settings: fix eval
Date: Sat, 24 Aug 2024 00:10:50 +0000
Message-ID: <336893.patch.c494ae343b15@nixpkgs.nixlore.dev>
In-Reply-To: <336893@nixpkgs.nixlore.dev>
References: <336893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336893/commits/c494ae343b15740904945e517c3bf02414e41846
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdm-settings/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdm-settings/package.nix b/pkgs/by-name/gd/gdm-settings/package.nix
index ab34a2eefb13..69527131ca14 100644
--- a/pkgs/by-name/gd/gdm-settings/package.nix
+++ b/pkgs/by-name/gd/gdm-settings/package.nix
@@ -6,7 +6,7 @@
   blueprint-compiler,
   desktop-file-utils,
   glib,
-  gnome,
+  gdm,
   libadwaita,
   meson,
   ninja,
@@ -63,6 +63,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "gdm-settings";
-    inherit (gnome.gdm.meta) platforms;
+    inherit (gdm.meta) platforms;
   };
 }
