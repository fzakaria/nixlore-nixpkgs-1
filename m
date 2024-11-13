From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] alist: add nixosTest
Date: Wed, 13 Nov 2024 17:47:44 +0000
Message-ID: <355716.patch.37a39c9ec16d@nixpkgs.nixlore.dev>
In-Reply-To: <355716@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716/commits/37a39c9ec16df02d8615e68a8064f654939843c5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alist/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index 15e15148b331..cdea726820e0 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -8,6 +8,7 @@
   installShellFiles,
   versionCheckHook,
   callPackage,
+  nixosTests,
 }:
 buildGoModule rec {
   pname = "alist";
@@ -92,6 +93,9 @@ buildGoModule rec {
 
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
+    tests = {
+      inherit (nixosTests) alist;
+    };
   };
 
   meta = {
