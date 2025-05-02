From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vinegar: use finalAttrs
Date: Fri, 02 May 2025 12:48:35 +0000
Message-ID: <403617.patch.d4f59b601f38@nixpkgs.nixlore.dev>
In-Reply-To: <403617@nixpkgs.nixlore.dev>
References: <403617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403617/commits/d4f59b601f38106454a4b7e59e8ceabcdabc9724
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 8a6bb7daf1fc..63351c4c8787 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -53,14 +53,14 @@ let
         ];
       });
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "vinegar";
   version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "vinegarhq";
     repo = "vinegar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7rc6LKZx0OOZDedtTpHIQT4grx1FejRiVnJnVDUddy4=";
   };
 
@@ -133,7 +133,7 @@ buildGoModule rec {
           winetricks
         ]
       } \
-      --prefix PUREGOTK_LIB_FOLDER : ${passthru.libraryPath}/lib
+      --prefix PUREGOTK_LIB_FOLDER : ${finalAttrs.passthru.libraryPath}/lib
   '';
 
   passthru = {
@@ -155,7 +155,7 @@ buildGoModule rec {
   };
 
   meta = {
-    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
+    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${finalAttrs.version}";
     description = "Open-source, minimal, configurable, fast bootstrapper for running Roblox Studio on Linux";
     homepage = "https://github.com/vinegarhq/vinegar";
     license = lib.licenses.gpl3Only;
@@ -164,4 +164,4 @@ buildGoModule rec {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
-}
+})
