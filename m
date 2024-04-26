From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] SSProve does not compile with math-comp 1.18.0.
Date: Fri, 26 Apr 2024 13:34:34 +0000
Message-ID: <306981.patch.662a5974cd92@nixpkgs.nixlore.dev>
In-Reply-To: <306981@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981/commits/662a5974cd92faa6eb353f00809c0d0da7ecc817
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssprove/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index e30b36d8c376..b53e669f4140 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -20,11 +20,8 @@
     # will always only output version 1.18.0 for Coq 8.17.
     # Hence, the Coq 8.17 and math-comp 1.17.0 must be explicitly set
     # to load it.
-    # With the below statement, one gets math-comp 1.18.0 even for
-    # coqPackages_8_17. Yet it is possible to override math-comp to version
-    # 1.17.0 and still get SSProve version 0.1.0. But for math-comp
-    # version 1.17.0 there is no CI job.
-    { cases = ["8.17" (range "1.17.0" "1.18.0")]; out = "0.1.0"; }
+    # (This version is not on the math-comp CI and hence not checked.)
+    { cases = ["8.17" "1.17.0"]; out = "0.1.0"; }
   ] null;
 
   releaseRev = v: "v${v}";
@@ -41,7 +38,7 @@
   meta = with lib; {
     description = "SSProve: A Foundational Framework for Modular Cryptographic Proofs in Coq";
     license = licenses.mit;
-    maintainers = [ "Theo Winterhalter" ];
+    maintainers = [ "Philipp Haselwarter <philipp@haselwarter.org>" ];
   };
 
 })
