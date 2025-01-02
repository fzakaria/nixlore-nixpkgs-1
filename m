From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] lvtk: install includes in regular location
Date: Thu, 02 Jan 2025 14:38:41 +0000
Message-ID: <370256.patch.ec1af801cb24@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/ec1af801cb24f2d207f08ae794a08830ab26ecb3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttl2c (next commit) looks for them there.
---
 pkgs/by-name/lv/lvtk/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lv/lvtk/package.nix b/pkgs/by-name/lv/lvtk/package.nix
index fc5dacaba82d..7e0b9f8ff379 100644
--- a/pkgs/by-name/lv/lvtk/package.nix
+++ b/pkgs/by-name/lv/lvtk/package.nix
@@ -37,11 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
     pugl
   ];
 
+  postInstall = ''
+    mv $out/include/lvtk-3.0/lvtk $out/include/
+    rmdir $out/include/lvtk-3.0/
+  '';
+
   enableParallelBuilding = true;
 
   meta = {
     description = "Set C++ wrappers around the LV2 C API";
-    mainProgram = "ttl2c";
     homepage = "https://lvtk.org/";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
