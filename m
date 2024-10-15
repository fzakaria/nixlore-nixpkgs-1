From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] setconf: migrate to by-name
Date: Tue, 15 Oct 2024 00:04:38 +0000
Message-ID: <348648.patch.b44d8783a696@nixpkgs.nixlore.dev>
In-Reply-To: <348648@nixpkgs.nixlore.dev>
References: <348648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348648/commits/b44d8783a6964eabb4f254de91fb569415e7ac19
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setconf/package.nix | 32 +++++++++++++++++++++++++++++
 pkgs/tools/misc/setconf/default.nix | 32 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/se/setconf/package.nix
 delete mode 100644 pkgs/tools/misc/setconf/default.nix

diff --git a/pkgs/by-name/se/setconf/package.nix b/pkgs/by-name/se/setconf/package.nix
new file mode 100644
index 000000000000..fb6aeefd84ae
--- /dev/null
+++ b/pkgs/by-name/se/setconf/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+let
+  self = python3Packages.buildPythonApplication {
+    pname = "setconf";
+    version = "0.7.7";
+
+    src = fetchFromGitHub {
+      owner = "xyproto";
+      repo = "setconf";
+      rev = self.version;
+      hash = "sha256-HYZdDtDlGrT3zssDdMW3559hhC+cPy8qkmM8d9zEa1A=";
+    };
+
+    build-system = with python3Packages; [ setuptools ];
+
+    pyproject = true;
+
+    meta = {
+      homepage = "https://github.com/xyproto/setconf";
+      description = "Small utility for changing settings in configuration textfiles";
+      changelog = "https://github.com/xyproto/setconf/releases/tag/${self.src.rev}";
+      mainProgram = "setconf";
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
+  };
+in
+self
diff --git a/pkgs/tools/misc/setconf/default.nix b/pkgs/tools/misc/setconf/default.nix
deleted file mode 100644
index fb6aeefd84ae..000000000000
--- a/pkgs/tools/misc/setconf/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-let
-  self = python3Packages.buildPythonApplication {
-    pname = "setconf";
-    version = "0.7.7";
-
-    src = fetchFromGitHub {
-      owner = "xyproto";
-      repo = "setconf";
-      rev = self.version;
-      hash = "sha256-HYZdDtDlGrT3zssDdMW3559hhC+cPy8qkmM8d9zEa1A=";
-    };
-
-    build-system = with python3Packages; [ setuptools ];
-
-    pyproject = true;
-
-    meta = {
-      homepage = "https://github.com/xyproto/setconf";
-      description = "Small utility for changing settings in configuration textfiles";
-      changelog = "https://github.com/xyproto/setconf/releases/tag/${self.src.rev}";
-      mainProgram = "setconf";
-      maintainers = with lib.maintainers; [ AndersonTorres ];
-    };
-  };
-in
-self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86f1ee307fb5..737ff3bfd98d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32325,8 +32325,6 @@ with pkgs;
 
   secretscanner = callPackage ../tools/security/secretscanner { };
 
-  setconf = callPackage ../tools/misc/setconf { };
-
   semiphemeral = callPackage ../tools/misc/semiphemeral { };
 
   semver = callPackage ../applications/misc/semver { };
