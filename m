From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] webkitgtk_{4_0,4_1,6_0}: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:45 +0000
Message-ID: <370995.patch.d60afbe3b18d@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/d60afbe3b18d318c249f73386d876def42eb32e0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/webkitgtk/default.nix           | 20 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 21 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 536c3da317bb..38578bd65d2d 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -45,7 +45,6 @@
   libidn,
   libedit,
   readline,
-  apple_sdk,
   libGL,
   libGLU,
   libgbm,
@@ -175,25 +174,6 @@ clangStdenv.mkDerivation (finalAttrs: {
       libedit
       readline
     ]
-    ++
-      lib.optional
-        (
-          clangStdenv.hostPlatform.isDarwin
-          && lib.versionOlder clangStdenv.hostPlatform.darwinSdkVersion "11.0"
-        )
-        (
-          # this can likely be removed as:
-          # "libproc.h is included in the 10.12 SDK Libsystem and should be identical to this one."
-          # but the package is marked broken on darwin so unable to test
-
-          # Pull a header that contains a definition of proc_pid_rusage().
-          # (We pick just that one because using the other headers from `sdk` is not
-          # compatible with our C++ standard library. This header is already in
-          # the standard library on aarch64)
-          runCommand "webkitgtk_headers" { } ''
-            install -Dm444 "${lib.getDev apple_sdk.sdk}"/include/libproc.h "$out"/include/libproc.h
-          ''
-        )
     ++ lib.optionals clangStdenv.hostPlatform.isLinux [
       libseccomp
       libmanette
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f5af7921c58..39ebc40b1fe0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10900,7 +10900,6 @@ with pkgs;
     harfbuzz = harfbuzzFull;
     libsoup = libsoup_2_4;
     inherit (gst_all_1) gst-plugins-base gst-plugins-bad;
-    inherit (darwin) apple_sdk;
   };
 
   webkitgtk_4_1 = webkitgtk_4_0.override {
