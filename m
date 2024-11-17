From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lact: refactor
Date: Sun, 17 Nov 2024 03:07:51 +0000
Message-ID: <356625.patch.be8bf5440a47@nixpkgs.nixlore.dev>
In-Reply-To: <356625@nixpkgs.nixlore.dev>
References: <356625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356625/commits/be8bf5440a476b3ee9187c42d9eddd8963e89a12
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 9118e4c79906..149f389b64c8 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -9,7 +9,6 @@
 , libdrm
 , vulkan-loader
 , coreutils
-, hwdata
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -66,12 +65,12 @@ rustPlatform.buildRustPackage rec {
       --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Linux AMDGPU Controller";
     homepage = "https://github.com/ilya-zlobintsev/LACT";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ figsoda ];
+    platforms = lib.platforms.linux;
     mainProgram = "lact";
   };
 }
