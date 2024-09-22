From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ophis: migrate to by-name
Date: Sun, 22 Sep 2024 23:33:28 +0000
Message-ID: <343825.patch.ad8bd9ff48ed@nixpkgs.nixlore.dev>
In-Reply-To: <343825@nixpkgs.nixlore.dev>
References: <343825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343825/commits/ad8bd9ff48ed55b162eb6922e298da82ecb1b3fb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophis/package.nix            | 42 ++++++++++++++++++++
 pkgs/development/compilers/ophis/default.nix | 42 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/op/ophis/package.nix
 delete mode 100644 pkgs/development/compilers/ophis/default.nix

diff --git a/pkgs/by-name/op/ophis/package.nix b/pkgs/by-name/op/ophis/package.nix
new file mode 100644
index 000000000000..43febd6002bf
--- /dev/null
+++ b/pkgs/by-name/op/ophis/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  unstableGitUpdater,
+}:
+
+let
+  self = python3Packages.buildPythonApplication {
+    pname = "ophis";
+    version = "0-unstable-2019-04-13";
+
+    src = fetchFromGitHub {
+      owner = "michaelcmartin";
+      repo = "Ophis";
+      rev = "99f074da278d4ec80689c0e22e20c5552ea12512";
+      hash = "sha256-2x8vwLTSngqQqmVrVh/mM4peATgaRqOSwrfm5XCkg/g=";
+    };
+
+    sourceRoot = "${self.src.name}/src";
+
+    passthru = {
+      updateScript = unstableGitUpdater { };
+    };
+
+    meta = {
+      homepage = "http://michaelcmartin.github.io/Ophis/";
+      description = "Cross-assembler for the 6502 series of microprocessors";
+      longDescription = ''
+        Ophis is an assembler for the 6502 microprocessor - the famous chip used
+        in the vast majority of the classic 8-bit computers and consoles. Its
+        primary design goals are code readability and output flexibility - Ophis
+        has successfully been used to create programs for the Nintendo
+        Entertainment System, the Atari 2600, and the Commodore 64.
+      '';
+      license = lib.licenses.mit;
+      mainProgram = "ophis";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
+  };
+in
+self
diff --git a/pkgs/development/compilers/ophis/default.nix b/pkgs/development/compilers/ophis/default.nix
deleted file mode 100644
index 43febd6002bf..000000000000
--- a/pkgs/development/compilers/ophis/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  unstableGitUpdater,
-}:
-
-let
-  self = python3Packages.buildPythonApplication {
-    pname = "ophis";
-    version = "0-unstable-2019-04-13";
-
-    src = fetchFromGitHub {
-      owner = "michaelcmartin";
-      repo = "Ophis";
-      rev = "99f074da278d4ec80689c0e22e20c5552ea12512";
-      hash = "sha256-2x8vwLTSngqQqmVrVh/mM4peATgaRqOSwrfm5XCkg/g=";
-    };
-
-    sourceRoot = "${self.src.name}/src";
-
-    passthru = {
-      updateScript = unstableGitUpdater { };
-    };
-
-    meta = {
-      homepage = "http://michaelcmartin.github.io/Ophis/";
-      description = "Cross-assembler for the 6502 series of microprocessors";
-      longDescription = ''
-        Ophis is an assembler for the 6502 microprocessor - the famous chip used
-        in the vast majority of the classic 8-bit computers and consoles. Its
-        primary design goals are code readability and output flexibility - Ophis
-        has successfully been used to create programs for the Nintendo
-        Entertainment System, the Atari 2600, and the Commodore 64.
-      '';
-      license = lib.licenses.mit;
-      mainProgram = "ophis";
-      maintainers = with lib.maintainers; [ AndersonTorres ];
-    };
-  };
-in
-self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd0998b9b288..5084d597fa8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4647,8 +4647,6 @@ with pkgs;
 
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
-  ophis = callPackage ../development/compilers/ophis { };
-
   open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
   openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
