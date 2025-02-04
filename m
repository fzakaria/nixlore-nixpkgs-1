From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pulumiPackages: add pname argument for mkPulumiPackage
Date: Tue, 04 Feb 2025 15:15:37 +0000
Message-ID: <379358.patch.20b05cad8dc9@nixpkgs.nixlore.dev>
In-Reply-To: <379358@nixpkgs.nixlore.dev>
References: <379358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379358/commits/20b05cad8dc91f071bbab9bafb3db74d3dfa8396
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/base.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
index 5f5857f1a1fd..400edb3dc656 100644
--- a/pkgs/tools/admin/pulumi-packages/base.nix
+++ b/pkgs/tools/admin/pulumi-packages/base.nix
@@ -83,6 +83,7 @@ in
 { owner
 , repo
 , rev
+, pname ? repo
 , version
 , hash
 , vendorHash
@@ -108,9 +109,7 @@ let
   };
 in
 mkBasePackage ({
-  inherit meta src version vendorHash extraLdflags env;
-
-  pname = repo;
+  inherit meta src version pname vendorHash extraLdflags env;
 
   nativeBuildInputs = [
     pulumi-gen
@@ -130,8 +129,6 @@ mkBasePackage ({
   '';
 
   passthru.sdks.python = mkPythonPackage {
-    inherit meta src version;
-
-    pname = repo;
+    inherit meta src version pname;
   };
 } // args)
