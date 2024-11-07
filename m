From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulumi: fix build
Date: Thu, 07 Nov 2024 06:40:38 +0000
Message-ID: <354150.patch.e75af26e67d7@nixpkgs.nixlore.dev>
In-Reply-To: <354150@nixpkgs.nixlore.dev>
References: <354150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354150/commits/e75af26e67d757246e36e0d5fc93150c4cf3aeb1
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 7353649c5a56..ca021b8906e5 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  protobuf,
+  protobuf4,
   dill,
   grpcio,
   pulumi,
@@ -22,9 +22,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     semver
-    protobuf
+    protobuf4
     dill
-    grpcio
+    (grpcio.override { protobuf = protobuf4; })
     pyyaml
     six
   ];
