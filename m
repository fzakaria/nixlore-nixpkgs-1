From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] amdgpu-top: add passthru.updateScript
Date: Mon, 28 Oct 2024 08:51:25 +0000
Message-ID: <351840.patch.bec30d6e73cb@nixpkgs.nixlore.dev>
In-Reply-To: <351840@nixpkgs.nixlore.dev>
References: <351840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351840/commits/bec30d6e73cbddb95d23e373d52d6cf74c7e44c4
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdgpu_top/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 481e83bf67cd..3433e35a8a48 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -11,6 +11,7 @@
   libXrandr,
   libXi,
   libXcursor,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -51,13 +52,15 @@ rustPlatform.buildRustPackage rec {
     patchelf --set-rpath "${lib.makeLibraryPath buildInputs}" $out/bin/${pname}
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Tool to display AMDGPU usage";
     homepage = "https://github.com/Umio-Yasuno/amdgpu_top";
     changelog = "https://github.com/Umio-Yasuno/amdgpu_top/releases";
-    license = licenses.mit;
-    maintainers = with maintainers; [ geri1701 ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ geri1701 ];
+    platforms = lib.platforms.linux;
     mainProgram = "amdgpu_top";
   };
 }
