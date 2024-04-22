From: "matus.benko" <matus.benko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mockoon: 6.1.0 -> 8.0.0
Date: Mon, 22 Apr 2024 19:39:18 +0000
Message-ID: <306091.patch.ee90bd3fc30f@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091/commits/ee90bd3fc30f0dae07f7dfbeea83055e7aa829db
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mockoon/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/mockoon/default.nix b/pkgs/tools/networking/mockoon/default.nix
index 0a2670009cce..fa7183061698 100644
--- a/pkgs/tools/networking/mockoon/default.nix
+++ b/pkgs/tools/networking/mockoon/default.nix
@@ -1,15 +1,16 @@
 { lib
 , appimageTools
 , fetchurl
+, nix-update-script
 }:
 
 let
   pname = "mockoon";
-  version = "6.1.0";
+  version = "8.0.0";
 
   src = fetchurl {
-    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.AppImage";
-    hash = "sha256-harZU3TTIzfJoY/jAQI0dm7YSOr24Y9xk9L5ZaBLdD8=";
+    url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
+    hash = "sha256-mhUjV8yFXS76kJDj28VeIv4/PlnKos/Ugo9k3RHnRaM=";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -30,6 +31,8 @@ appimageTools.wrapType2 {
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     description = "The easiest and quickest way to run mock APIs locally";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
