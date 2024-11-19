From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] mvfst: move to `pkgs/by-name`
Date: Tue, 19 Nov 2024 15:13:58 +0000
Message-ID: <357299.patch.a2a7d14233d2@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/a2a7d14233d25418d959461d99db221f610c2115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d76e1dc840eb0d018f11ec88d8808c71052e29cd)
---
 pkgs/by-name/mv/mvfst/package.nix            | 46 ++++++++++++++++++++
 pkgs/development/libraries/mvfst/default.nix | 46 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/mv/mvfst/package.nix
 delete mode 100644 pkgs/development/libraries/mvfst/default.nix

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
new file mode 100644
index 000000000000..429de18e2267
--- /dev/null
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  fizz,
+  folly,
+  gflags,
+  glog,
+  apple-sdk_11,
+  darwinMinVersionHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mvfst";
+  version = "2024.03.11.00";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "mvfst";
+    rev = "v${version}";
+    sha256 = "sha256-KjNTDgpiR9EG42Agl2JFJoPo5+8GlS27oPMWpdLq2v8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs =
+    [
+      fizz
+      folly
+      gflags
+      glog
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "11.0")
+    ];
+
+  meta = with lib; {
+    description = "Implementation of the QUIC transport protocol";
+    homepage = "https://github.com/facebook/mvfst";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ris ];
+  };
+}
diff --git a/pkgs/development/libraries/mvfst/default.nix b/pkgs/development/libraries/mvfst/default.nix
deleted file mode 100644
index 429de18e2267..000000000000
--- a/pkgs/development/libraries/mvfst/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  fizz,
-  folly,
-  gflags,
-  glog,
-  apple-sdk_11,
-  darwinMinVersionHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mvfst";
-  version = "2024.03.11.00";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "mvfst";
-    rev = "v${version}";
-    sha256 = "sha256-KjNTDgpiR9EG42Agl2JFJoPo5+8GlS27oPMWpdLq2v8=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs =
-    [
-      fizz
-      folly
-      gflags
-      glog
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_11
-      (darwinMinVersionHook "11.0")
-    ];
-
-  meta = with lib; {
-    description = "Implementation of the QUIC transport protocol";
-    homepage = "https://github.com/facebook/mvfst";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ris ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c2515b8d1df..be1d4e0f537a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10461,8 +10461,6 @@ with pkgs;
 
   mpich-pmix = mpich.override { pmixSupport = true; withPm = [ ]; };
 
-  mvfst = callPackage ../development/libraries/mvfst { };
-
   mygpoclient = with python3.pkgs; toPythonApplication mygpoclient;
 
   mygui = callPackage ../development/libraries/mygui {
