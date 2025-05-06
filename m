From: "Cory Schwartz" <cory.is.evil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] space2meta: refactor to use finalAttrs; move to pkgs/by-name
Date: Tue, 06 May 2025 21:07:08 +0000
Message-ID: <404752.patch.684380187e30@nixpkgs.nixlore.dev>
In-Reply-To: <404752@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752/commits/684380187e30d3791789f48b9077bd839187dc04
X-GitHub-Login: coryschwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space2meta/package.nix        | 30 +++++++++++++++++++
 .../interception-tools/space2meta.nix         | 30 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/sp/space2meta/package.nix
 delete mode 100644 pkgs/tools/inputmethods/interception-tools/space2meta.nix

diff --git a/pkgs/by-name/sp/space2meta/package.nix b/pkgs/by-name/sp/space2meta/package.nix
new file mode 100644
index 000000000000..bb9a6740a7f1
--- /dev/null
+++ b/pkgs/by-name/sp/space2meta/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+}:
+
+stdenv.mkDerivation( finalAttrs: {
+  pname = "space2meta";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    group = "interception";
+    owner = "linux/plugins";
+    repo = "space2meta";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MvpIe230I0TNzTO6ol1+DrpcFgqw0gF9Z22WMQLujb4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/interception/linux/plugins/space2meta";
+    description = "space2meta is a plugin for interception-tools to convert space key to meta key";
+    mainProgram = "space2meta";
+    license = licenses.mit;
+    maintainers = [ maintainers.vyp ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/tools/inputmethods/interception-tools/space2meta.nix b/pkgs/tools/inputmethods/interception-tools/space2meta.nix
deleted file mode 100644
index c61776171a92..000000000000
--- a/pkgs/tools/inputmethods/interception-tools/space2meta.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "space2meta";
-  version = "0.2.0";
-
-  src = fetchFromGitLab {
-    group = "interception";
-    owner = "linux/plugins";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-MvpIe230I0TNzTO6ol1+DrpcFgqw0gF9Z22WMQLujb4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/interception/linux/plugins/space2meta";
-    description = "Turn your space key into the meta key (a.k.a. win key, OS key, super key) when chorded to another key (on key release only).";
-    mainProgram = "space2meta";
-    license = licenses.mit;
-    maintainers = [ maintainers.vyp ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36a09922914b..e95f76d1155d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2702,7 +2702,7 @@ with pkgs;
     dual-function-keys =
       callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix
         { };
-    space2meta = callPackage ../tools/inputmethods/interception-tools/space2meta.nix { };
+    space2meta = callPackage ../by-name/sp/space2meta/package.nix { };
   };
 
   blacken-docs = with python3Packages; toPythonApplication blacken-docs;
