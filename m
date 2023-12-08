From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protobufVersions: init
Date: Fri, 08 Dec 2023 07:28:00 +0000
Message-ID: <272830.patch.1618e38711f3@nixpkgs.nixlore.dev>
In-Reply-To: <272830@nixpkgs.nixlore.dev>
References: <272830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272830/commits/1618e38711f368874829b1991329f172f1396606
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/21.nix    |  6 ----
 pkgs/development/libraries/protobuf/23.nix    |  6 ----
 pkgs/development/libraries/protobuf/24.nix    |  6 ----
 pkgs/development/libraries/protobuf/25.nix    |  6 ----
 pkgs/development/libraries/protobuf/3.20.nix  |  6 ----
 .../libraries/protobuf/default.nix            | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 25 +++++++------
 7 files changed, 48 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/development/libraries/protobuf/21.nix
 delete mode 100644 pkgs/development/libraries/protobuf/23.nix
 delete mode 100644 pkgs/development/libraries/protobuf/24.nix
 delete mode 100644 pkgs/development/libraries/protobuf/25.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.20.nix
 create mode 100644 pkgs/development/libraries/protobuf/default.nix

diff --git a/pkgs/development/libraries/protobuf/21.nix b/pkgs/development/libraries/protobuf/21.nix
deleted file mode 100644
index 09a8c81b3d13..000000000000
--- a/pkgs/development/libraries/protobuf/21.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic.nix ({
-  version = "21.12";
-  hash = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/23.nix b/pkgs/development/libraries/protobuf/23.nix
deleted file mode 100644
index abb2cc2f4460..000000000000
--- a/pkgs/development/libraries/protobuf/23.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic.nix ({
-  version = "23.4";
-  hash = "sha256-eI+mrsZAOLEsdyTC3B+K+GjD3r16CmPx1KJ2KhCwFdg=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/24.nix b/pkgs/development/libraries/protobuf/24.nix
deleted file mode 100644
index 6741b8afe52e..000000000000
--- a/pkgs/development/libraries/protobuf/24.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic.nix ({
-  version = "24.4";
-  hash = "sha256-I+Xtq4GOs++f/RlVff9MZuolXrMLmrZ2z6mkBayqQ2s=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/25.nix b/pkgs/development/libraries/protobuf/25.nix
deleted file mode 100644
index b994f6060942..000000000000
--- a/pkgs/development/libraries/protobuf/25.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic.nix ({
-  version = "25.1";
-  hash = "sha256-w6556kxftVZ154LrZB+jv9qK+QmMiUOGj6EcNwiV+yo=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/3.20.nix b/pkgs/development/libraries/protobuf/3.20.nix
deleted file mode 100644
index bae3550f8f05..000000000000
--- a/pkgs/development/libraries/protobuf/3.20.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... } @ args:
-
-callPackage ./generic-v3.nix ({
-  version = "3.20.3";
-  sha256 = "sha256-u/1Yb8+mnDzc3OwirpGESuhjkuKPgqDAvlgo3uuzbbk=";
-} // args)
diff --git a/pkgs/development/libraries/protobuf/default.nix b/pkgs/development/libraries/protobuf/default.nix
new file mode 100644
index 000000000000..727b977f819b
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/default.nix
@@ -0,0 +1,36 @@
+{ lib, pkgs }:
+
+lib.makeScope pkgs.newScope(self: with self; {
+  protobuf = protobuf_24;
+
+  protobuf_25 = callPackage ./generic.nix {
+    version = "25.1";
+    hash = "sha256-w6556kxftVZ154LrZB+jv9qK+QmMiUOGj6EcNwiV+yo=";
+    abseil-cpp = pkgs.abseil-cpp_202308;
+  };
+
+  protobuf_24 = callPackage ./generic.nix {
+    version = "24.4";
+    hash = "sha256-I+Xtq4GOs++f/RlVff9MZuolXrMLmrZ2z6mkBayqQ2s=";
+  };
+
+  protobuf_23 = callPackage ./generic.nix {
+    version = "23.4";
+    hash = "sha256-eI+mrsZAOLEsdyTC3B+K+GjD3r16CmPx1KJ2KhCwFdg=";
+  };
+
+  protobuf_21 = callPackage ./generic.nix {
+    version = "21.12";
+    hash = "sha256-VZQEFHq17UsTH5CZZOcJBKiScGV2xPJ/e6gkkVliRCU=";
+    abseil-cpp = pkgs.abseil-cpp_202103;
+  };
+
+  protobuf3_20 = callPackage ./generic-v3.nix {
+    version = "3.20.3";
+    sha256 = "sha256-u/1Yb8+mnDzc3OwirpGESuhjkuKPgqDAvlgo3uuzbbk=";
+    abseil-cpp = pkgs.abseil-cpp_202103;
+  };
+
+  protobuf_3_20 = protobuf3_20;
+})
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe4ee207b4e2..cfd1a3d1139c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24574,20 +24574,19 @@ with pkgs;
 
   prospector = callPackage ../development/tools/prospector { };
 
-  protobuf = protobuf_24;
-
-  protobuf_25 = callPackage ../development/libraries/protobuf/25.nix {
-    abseil-cpp = abseil-cpp_202308;
-  };
-  protobuf_24 = callPackage ../development/libraries/protobuf/24.nix { };
-  protobuf_23 = callPackage ../development/libraries/protobuf/23.nix { };
-  protobuf_21 = callPackage ../development/libraries/protobuf/21.nix {
-    abseil-cpp = abseil-cpp_202103;
-  };
+  protobufVersions = lib.recurseIntoAttrs (import ../development/libraries/protobuf {
+    inherit lib pkgs;
+  });
 
-  protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix {
-    abseil-cpp = abseil-cpp_202103;
-  };
+  inherit (protobufVersions)
+    protobuf
+    protobuf_25
+    protobuf_24
+    protobuf_23
+    protobuf_21
+    protobuf3_20
+    protobuf_3_20
+    ;
 
   protobufc = callPackage ../development/libraries/protobufc { };
 
