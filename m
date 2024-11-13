From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anyrun: drop Apple support
Date: Wed, 13 Nov 2024 00:30:19 +0000
Message-ID: <355557.patch.e52b835f2535@nixpkgs.nixlore.dev>
In-Reply-To: <355557@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557/commits/e52b835f253529ad2766c714fab3b955583c5fc1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyrun/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 27e5e1074c2f..3a134182d29b 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -11,7 +11,6 @@
   gtk3,
   pango,
   stdenv,
-  darwin,
   wayland,
   gtk-layer-shell,
   unstableGitUpdater,
@@ -39,18 +38,16 @@ rustPlatform.buildRustPackage rec {
     wrapGAppsHook3
   ];
 
-  buildInputs =
-    [
-      atk
-      cairo
-      gdk-pixbuf
-      glib
-      gtk3
-      gtk-layer-shell
-      pango
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland ];
+  buildInputs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    gtk-layer-shell
+    pango
+    wayland
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
@@ -73,5 +70,6 @@ rustPlatform.buildRustPackage rec {
       NotAShelf
     ];
     mainProgram = "anyrun";
+    platforms = lib.platforms.linux;
   };
 }
