From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blender: add updateScript
Date: Fri, 02 May 2025 22:46:16 +0000
Message-ID: <403769.patch.c680dc2c3c61@nixpkgs.nixlore.dev>
In-Reply-To: <403769@nixpkgs.nixlore.dev>
References: <403769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403769/commits/c680dc2c3c614e59876b86f1cf3aad4687549822
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change srcs -> src otherwise nix-update does not update the hash; we
don’t need srcs anymore, anyway, as there is now only one.
---
 pkgs/by-name/bl/blender/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 95f7ca7ddfc8..a58eb975eefc 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -53,6 +53,7 @@
   llvmPackages,
   makeWrapper,
   mesa,
+  nix-update-script,
   openUsdSupport ? !stdenv.hostPlatform.isDarwin,
   openal,
   opencollada-blender,
@@ -114,7 +115,7 @@ stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
   version = "4.4.1";
 
-  srcs = fetchzip {
+  src = fetchzip {
     name = "source";
     url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
     hash = "sha256-5MsJ7UFpwwtaq905CiTkas/qPYOaeiacSSl3qu9h5w0=";
@@ -414,6 +415,12 @@ stdenv'.mkDerivation (finalAttrs: {
         }], check=True)  # noqa: E501
       '';
     };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://projects.blender.org/blender/blender"
+      ];
+    };
   };
 
   meta = {
