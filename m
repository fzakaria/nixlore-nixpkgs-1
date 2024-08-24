From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm-settings: Fix eval
Date: Sat, 24 Aug 2024 00:13:58 +0000
Message-ID: <336894.patch.5b8cee23f08a@nixpkgs.nixlore.dev>
In-Reply-To: <336894@nixpkgs.nixlore.dev>
References: <336894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336894/commits/5b8cee23f08a8fc4732aa8a435eb5a3cc27cc210
X-GitHub-Login: jtojnar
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
