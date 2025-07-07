From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsPlain.<system>: init
Date: Mon, 07 Jul 2025 18:24:14 +0000
Message-ID: <423281.patch.9b540cf2ab56@nixpkgs.nixlore.dev>
In-Reply-To: <423281@nixpkgs.nixlore.dev>
References: <423281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423281/commits/9b540cf2ab5635918ddf2692fef297670a309b3a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for repeated ad hoc usage of a package set, as in
https://github.com/NixOS/nixpkgs/pull/423276
---
 pkgs/top-level/pkgs-plain.nix | 13 +++++++++++++
 pkgs/top-level/stage.nix      | 11 +++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/top-level/pkgs-plain.nix

diff --git a/pkgs/top-level/pkgs-plain.nix b/pkgs/top-level/pkgs-plain.nix
new file mode 100644
index 000000000000..24603307f365
--- /dev/null
+++ b/pkgs/top-level/pkgs-plain.nix
@@ -0,0 +1,13 @@
+# NOTE: This file must *be* an attrset; not a function. Otherwise, it will not be
+#       memoized by the Nix evaluator. In other words, these package sets will
+#       be re-evaluated unnecessarily, potentially many times, because code that
+#       uses this (i.e. pkgsPlain) does not care about this reuse, by design.
+let
+  lib = import ../../lib;
+in
+lib.genAttrs lib.platforms.all (
+  system:
+  import ./default.nix {
+    localSystem = system;
+  }
+)
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 2334242238d5..8dc9973ac830 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -324,6 +324,17 @@ let
           // stdenv.hostPlatform.gcc or { };
       };
     });
+
+    /**
+      A set of package sets that is
+      - natively compiled, i.e. buildPlatform == hostPlatform
+      - default Nixpkgs configuration
+
+      These package sets are memoized so that you can reference them multiple
+      times in the same Nix evaluator process without causing any unnecessary
+      evaluation.
+    */
+    pkgsPlain = import ./pkgs-plain.nix;
   };
 
   # The complete chain of package set builders, applied from top to bottom.
