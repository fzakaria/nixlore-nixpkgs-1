From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] cyber: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:02 +0000
Message-ID: <307268.patch.5299b338f1c0@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/5299b338f1c07a7244b35f64a925224d679d10cd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyber/package.nix             | 39 +++++++++++++++++++
 .../interpreters/cyber/default.nix            | 39 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 40 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/cy/cyber/package.nix
 delete mode 100644 pkgs/development/interpreters/cyber/default.nix

diff --git a/pkgs/by-name/cy/cyber/package.nix b/pkgs/by-name/cy/cyber/package.nix
new file mode 100644
index 000000000000..c36f80f5c39f
--- /dev/null
+++ b/pkgs/by-name/cy/cyber/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, zig
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cyber";
+  version = "unstable-2023-09-19";
+
+  src = fetchFromGitHub {
+    owner = "fubark";
+    repo = "cyber";
+    rev = "f95cd189cf090d26542a87b1d2ced461e75fa1a7";
+    hash = "sha256-ctEd8doXMKq3L9/T+jOcWqlBQN0pVhsu9DjBXsg/u/4=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  zigBuildFlags = [
+    "cli"
+  ];
+
+  env = {
+    COMMIT = lib.substring 0 7 src.rev;
+  };
+
+  meta = with lib; {
+    description = "A fast, efficient, and concurrent scripting language";
+    mainProgram = "cyber";
+    homepage = "https://github.com/fubark/cyber";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    inherit (zig.meta) platforms;
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/development/interpreters/cyber/default.nix b/pkgs/development/interpreters/cyber/default.nix
deleted file mode 100644
index c36f80f5c39f..000000000000
--- a/pkgs/development/interpreters/cyber/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, zig
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cyber";
-  version = "unstable-2023-09-19";
-
-  src = fetchFromGitHub {
-    owner = "fubark";
-    repo = "cyber";
-    rev = "f95cd189cf090d26542a87b1d2ced461e75fa1a7";
-    hash = "sha256-ctEd8doXMKq3L9/T+jOcWqlBQN0pVhsu9DjBXsg/u/4=";
-  };
-
-  nativeBuildInputs = [
-    zig.hook
-  ];
-
-  zigBuildFlags = [
-    "cli"
-  ];
-
-  env = {
-    COMMIT = lib.substring 0 7 src.rev;
-  };
-
-  meta = with lib; {
-    description = "A fast, efficient, and concurrent scripting language";
-    mainProgram = "cyber";
-    homepage = "https://github.com/fubark/cyber";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    inherit (zig.meta) platforms;
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ed0f9661778..939628928d58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30261,7 +30261,7 @@ with pkgs;
 
   cwm = callPackage ../applications/window-managers/cwm { };
 
-  cyber = callPackage ../development/interpreters/cyber {
+  cyber = callPackage ../by-name/cy/cyber/package.nix {
     zig = zig_0_11;
   };
 
