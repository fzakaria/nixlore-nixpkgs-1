From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcl: tell gitUpdater to ignore rc
Date: Wed, 26 Mar 2025 00:40:44 +0000
Message-ID: <393254.patch.802befc10e39@nixpkgs.nixlore.dev>
In-Reply-To: <393254@nixpkgs.nixlore.dev>
References: <393254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393254/commits/802befc10e39f762133e4646b64b55040238ae9e
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 9870b6102e12..7d5caeeecf81 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -75,8 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_CUDA" true)
   ];
 
-  passthru = {
-    updateScript = gitUpdater { rev-prefix = "pcl-"; };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "pcl-";
+    ignoredVersions = "rc";
   };
 
   meta = {
