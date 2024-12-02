From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: use nix-update-script
Date: Mon, 02 Dec 2024 05:20:39 +0000
Message-ID: <360978.patch.b358952e09c3@nixpkgs.nixlore.dev>
In-Reply-To: <360978@nixpkgs.nixlore.dev>
References: <360978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360978/commits/b358952e09c3804c644161edf87303675c396add
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 8ee42672be39..e9ec27542df4 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -6,6 +6,7 @@
   stdenv,
   testers,
   gh,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -49,8 +50,11 @@ buildGoModule rec {
   # most tests require network access
   doCheck = false;
 
-  passthru.tests.version = testers.testVersion {
-    package = gh;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = gh;
+    };
   };
 
   meta = with lib; {
