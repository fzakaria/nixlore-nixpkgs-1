From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/srcOnly: init
Date: Wed, 09 Oct 2024 17:18:13 +0000
Message-ID: <347548.patch.1a1a4ebd7dc6@nixpkgs.nixlore.dev>
In-Reply-To: <347548@nixpkgs.nixlore.dev>
References: <347548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347548/commits/1a1a4ebd7dc60cbc921f03bfa73cd99f64afb2b4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/tests.nix | 28 +++++++++++++++++++++++++++
 pkgs/test/default.nix                 |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/build-support/src-only/tests.nix

diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
new file mode 100644
index 000000000000..7ea7c23621be
--- /dev/null
+++ b/pkgs/build-support/src-only/tests.nix
@@ -0,0 +1,28 @@
+{
+  runCommand,
+  srcOnly,
+  emptyDirectory,
+  glibc,
+}:
+
+let
+  emptySrc = srcOnly emptyDirectory;
+  glibcSrc = srcOnly glibc;
+in
+
+runCommand "srcOnly-tests" { } ''
+  # Test that emptySrc is empty
+  if [ -n "$(ls -A ${emptySrc})" ]; then
+    echo "emptySrc is not empty"
+    exit 1
+  fi
+
+  # Test that glibcSrc is not empty
+  if [ -z "$(ls -A ${glibcSrc})" ]; then
+    echo "glibcSrc is empty"
+    exit 1
+  fi
+
+  # Make $out exist to avoid build failure
+  mkdir -p $out
+''
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index adb112fd3668..2c9497712b32 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -180,6 +180,8 @@ with pkgs;
 
   auto-patchelf-hook = callPackage ./auto-patchelf-hook { };
 
+  srcOnly = callPackage ../build-support/src-only/tests.nix { };
+
   systemd = callPackage ./systemd { };
 
   replaceVars = recurseIntoAttrs (callPackage ./replace-vars { });
