From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb3: 0-unstable-2025-02-17 -> 3.0.1
Date: Thu, 17 Apr 2025 15:21:34 +0000
Message-ID: <399498.patch.1b6cf0c6660d@nixpkgs.nixlore.dev>
In-Reply-To: <399498@nixpkgs.nixlore.dev>
References: <399498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399498/commits/1b6cf0c6660d0c6b2860961cd20f3cb2d46c5e12
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb3/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
index 4a75148dcb68..a3d5f9f7eabc 100644
--- a/pkgs/by-name/in/influxdb3/package.nix
+++ b/pkgs/by-name/in/influxdb3/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "influxdb3";
-  version = "0-unstable-2025-02-17";
+  version = "3.0.1";
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb";
@@ -68,8 +68,10 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   passthru.updateScript = nix-update-script {
-    # Switch to "--version-regex" "v(3.*)" once the first real release tag is added
-    extraArgs = [ "--version=branch" ];
+    extraArgs = [
+      "--version-regex"
+      "v(3.*)"
+    ];
   };
 
   meta = {
