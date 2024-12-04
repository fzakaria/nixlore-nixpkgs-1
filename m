From: "Jeff Spiers" <jeff@cusk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix: conditional 7zz behaviour for unpacking joplin-desktop on x86_64-darwin with 7zz
Date: Wed, 04 Dec 2024 23:45:11 +0000
Message-ID: <361912.patch.e8bdeae3a3f8@nixpkgs.nixlore.dev>
In-Reply-To: <361912@nixpkgs.nixlore.dev>
References: <361912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361912/commits/e8bdeae3a3f85bd6436c66fa3fbae6a52228760e
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

h/t @wegank
https://github.com/NixOS/nixpkgs/pull/361912#issuecomment-2518923587
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 557be27e277c..003488c9393a 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -66,11 +66,19 @@ let
 
     nativeBuildInputs = [ _7zz ];
 
-    sourceRoot = "Joplin.app";
+    unpackPhase = ''
+      runHook preUnpack
+      7zz x $src || true
+      runHook postUnpack
+    '';
+
+    sourceRoot = if stdenv.hostPlatform.isx86_64 then "Joplin ${version}" else ".";
 
     installPhase = ''
-      mkdir -p $out/Applications/Joplin.app
-      cp -R . $out/Applications/Joplin.app
+      runHook preInstall
+      mkdir -p $out/Applications
+      cp -R Joplin.app $out/Applications
+      runHook postInstall
     '';
   };
 in
