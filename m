From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: tweak update scripts
Date: Sun, 18 May 2025 10:01:34 +0000
Message-ID: <408313.patch.46de1c5b735b@nixpkgs.nixlore.dev>
In-Reply-To: <408313@nixpkgs.nixlore.dev>
References: <408313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408313/commits/46de1c5b735bdb949b29c61c908a09fc0ffe6c0a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index e091666233c0..b58cc784bf3c 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -3,8 +3,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   fetchpatch,
-  libmongocrypt,
-  krb5,
   testers,
   nix-update-script,
 }:
@@ -53,7 +51,12 @@ buildNpmPackage (finalAttrs: {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
     };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^(?:v|mongosh@)(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
   };
 
   meta = {
