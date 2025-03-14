From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_23: 23.9.0 -> 23.10.0
Date: Fri, 14 Mar 2025 11:54:33 +0000
Message-ID: <389786.patch.8c6146b0acf4@nixpkgs.nixlore.dev>
In-Reply-To: <389786@nixpkgs.nixlore.dev>
References: <389786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389786/commits/8c6146b0acf491733d63afa398622cbbe6104bc6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9f8e53b70700f1edfe4b7964fbc598f4ebad58c)
---
 pkgs/development/web/nodejs/v23.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index 9d139332a538..622dd1453c00 100644
--- a/pkgs/development/web/nodejs/v23.nix
+++ b/pkgs/development/web/nodejs/v23.nix
@@ -14,8 +14,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "23.9.0";
-  sha256 = "c6b420bedbb049a6538c33af28abaf89011ccc879f0f0f81791675263c238f97";
+  version = "23.10.0";
+  sha256 = "b39e5fbd3debb8318ddea6af3e89b07dafb891421fb7ca99fbe19c99adabe5fd";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
@@ -56,6 +56,11 @@ buildNodejs {
       hash = "sha256-gmIyiSyNzC3pClL1SM2YicckWM+/2tsbV1xv2S3d5G0=";
       revert = true;
     })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/8342183036400b32dc2f51f465b99e9f142adf20.patch?full_index=1";
+      hash = "sha256-PjpytNx9aQUj2D82+bXtPJc8ROoPEGQNSoUbYh3RSs0=";
+      revert = true;
+    })
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/5669cb03d896130475a1668421264d19054207d1.patch?full_index=1";
       hash = "sha256-FWJYC5/v9nLyt3jBc6DI2rN0SQv6JABusfYTNEtvtp0=";
