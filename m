From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] math-comp 1.17.0 is currently only loadable explicitly and not tested on the CI. so I use a range to load 1.18.0.
Date: Fri, 26 Apr 2024 13:34:33 +0000
Message-ID: <306981.patch.67a7104c4faa@nixpkgs.nixlore.dev>
In-Reply-To: <306981@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981/commits/67a7104c4faa23ec6a63c34c2186819f1c14bb4b
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssprove/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index 7774ca585958..e30b36d8c376 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -12,9 +12,19 @@
 
   inherit version;
   defaultVersion = with lib.versions; lib.switch [coq.coq-version mathcomp.version] [
-    { cases = [(isEq "8.19") (isEq "2.2.0") ]; out = "0.2.0"; }
-    { cases = [(isEq "8.18") (isEq "2.1.0") ]; out = "0.2.0"; }
-    { cases = [(isEq "8.17") (isEq "1.17")]; out = "0.1.0"; }
+    { cases = ["8.19" "2.2.0" ]; out = "0.2.0"; }
+    { cases = ["8.18" "2.1.0" ]; out = "0.2.0"; }
+    # This is the original dependency:
+    # { cases = ["8.17" "1.18.0"]; out = "0.1.0"; }
+    # But it is not loadable. The math-comp nixpkgs configuration
+    # will always only output version 1.18.0 for Coq 8.17.
+    # Hence, the Coq 8.17 and math-comp 1.17.0 must be explicitly set
+    # to load it.
+    # With the below statement, one gets math-comp 1.18.0 even for
+    # coqPackages_8_17. Yet it is possible to override math-comp to version
+    # 1.17.0 and still get SSProve version 0.1.0. But for math-comp
+    # version 1.17.0 there is no CI job.
+    { cases = ["8.17" (range "1.17.0" "1.18.0")]; out = "0.1.0"; }
   ] null;
 
   releaseRev = v: "v${v}";
