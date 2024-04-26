From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] changes thanks to review comments by @vbgl
Date: Fri, 26 Apr 2024 13:34:35 +0000
Message-ID: <306981.patch.43e545ed3c06@nixpkgs.nixlore.dev>
In-Reply-To: <306981@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981/commits/43e545ed3c0616a2608eb2f3a2bd56e6f68cb7a6
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssprove/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index b53e669f4140..f05680ecc2aa 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -1,6 +1,6 @@
 { lib, mkCoqDerivation, coq, version ? null
 , equations
-, mathcomp
+, mathcomp-ssreflect
 , mathcomp-analysis
 , extructures
 , deriving
@@ -11,9 +11,8 @@
   owner = "SSProve";
 
   inherit version;
-  defaultVersion = with lib.versions; lib.switch [coq.coq-version mathcomp.version] [
-    { cases = ["8.19" "2.2.0" ]; out = "0.2.0"; }
-    { cases = ["8.18" "2.1.0" ]; out = "0.2.0"; }
+  defaultVersion = with lib.versions; lib.switch [coq.coq-version mathcomp-ssreflect.version] [
+    { cases = ["8.18" (range "2.1.0" "2.2.0")]; out = "0.2.0"; }
     # This is the original dependency:
     # { cases = ["8.17" "1.18.0"]; out = "0.1.0"; }
     # But it is not loadable. The math-comp nixpkgs configuration
@@ -30,7 +29,7 @@
   release."0.1.0".sha256 = "sha256-Yj+k+mBsudi3d6bRVlZLyM4UqQnzAX5tHvxtKoIuNTE=";
 
   propagatedBuildInputs = [equations
-                           mathcomp
+                           mathcomp-ssreflect
                            mathcomp-analysis
                            extructures
                            deriving];
@@ -38,7 +37,12 @@
   meta = with lib; {
     description = "SSProve: A Foundational Framework for Modular Cryptographic Proofs in Coq";
     license = licenses.mit;
-    maintainers = [ "Philipp Haselwarter <philipp@haselwarter.org>" ];
+    maintainers = [ {
+      name = "Sebastian Ertel";
+      email = "sebastian.ertel@gmail.com";
+      github = "sertel";
+      githubId = 3703100;
+    } ];
   };
 
 })
