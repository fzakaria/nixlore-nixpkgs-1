From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xeve: 0.5.0 -> 0.5.1
Date: Sat, 05 Oct 2024 00:33:34 +0000
Message-ID: <346552.patch.e62481829335@nixpkgs.nixlore.dev>
In-Reply-To: <346552@nixpkgs.nixlore.dev>
References: <346552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346552/commits/e62481829335973537e3527c66af98c7adaa7e30
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #322990
---
 pkgs/by-name/xe/xeve/package.nix | 78 +++++++++++++++-----------------
 1 file changed, 36 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
index 2f9f2b029d21..f7513d9c1298 100644
--- a/pkgs/by-name/xe/xeve/package.nix
+++ b/pkgs/by-name/xe/xeve/package.nix
@@ -9,41 +9,38 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xeve";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "mpeg5";
     repo = "xeve";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8jXntm/yFme9ZPImdW54jAr11hEsU1K+N5/7RLmITPs=";
+    hash = "sha256-/DcYv2fInr8MN1wpOgJHcFWEvW//7SIXccheRfeaTHM=";
   };
 
   patches =
-    lib.optionals (!lib.versionOlder "0.5.0" finalAttrs.version) (
-      builtins.map fetchpatch2 [
-        {
-          url = "https://github.com/mpeg5/xeve/commit/954ed6e0494cd2438fd15c717c0146e88e582b33.patch?full_index=1";
-          hash = "sha256-//NtOUm1fqPFvOM955N6gF+QgmOdmuVunwx/3s/G/J8=";
-        }
-        {
-          url = "https://github.com/mpeg5/xeve/commit/07a6f2a6d13dfaa0f73c3752f8cd802c251d8252.patch?full_index=1";
-          hash = "sha256-P9J7Y9O/lb/MSa5oCfft7z764AbLBLZnMmrmPEZPcws=";
-        }
-        {
-          url = "https://github.com/mpeg5/xeve/commit/0a0f3bd397161253b606bdbeaa518fbe019d24e1.patch?full_index=1";
-          hash = "sha256-PoZpE64gWkTUS4Q+SK+DH1I1Ac0UEzwwnlvpYN16hsI=";
-        }
-        {
-          url = "https://github.com/mpeg5/xeve/commit/e029f1619ecedbda152b8680641fa10eea9eeace.patch?full_index=1";
-          hash = "sha256-ooIBzNtGSjDgYvTzA8T0KB+QzsUiy14mPpoRqrHF3Pg=";
-        }
-      ]
-      ++ [
-        # Backport to 0.5.0 of upstream patch c564ac77c103dbba472df3e13f4733691fd499ed
-        ./0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch
-      ]
-    )
+    builtins.map fetchpatch2 [
+      {
+        url = "https://github.com/mpeg5/xeve/commit/954ed6e0494cd2438fd15c717c0146e88e582b33.patch?full_index=1";
+        hash = "sha256-//NtOUm1fqPFvOM955N6gF+QgmOdmuVunwx/3s/G/J8=";
+      }
+      {
+        url = "https://github.com/mpeg5/xeve/commit/07a6f2a6d13dfaa0f73c3752f8cd802c251d8252.patch?full_index=1";
+        hash = "sha256-P9J7Y9O/lb/MSa5oCfft7z764AbLBLZnMmrmPEZPcws=";
+      }
+      {
+        url = "https://github.com/mpeg5/xeve/commit/0a0f3bd397161253b606bdbeaa518fbe019d24e1.patch?full_index=1";
+        hash = "sha256-PoZpE64gWkTUS4Q+SK+DH1I1Ac0UEzwwnlvpYN16hsI=";
+      }
+      {
+        url = "https://github.com/mpeg5/xeve/commit/e029f1619ecedbda152b8680641fa10eea9eeace.patch?full_index=1";
+        hash = "sha256-ooIBzNtGSjDgYvTzA8T0KB+QzsUiy14mPpoRqrHF3Pg=";
+      }
+    ]
     ++ [
+      # Backport to 0.5.0 of upstream patch c564ac77c103dbba472df3e13f4733691fd499ed
+      ./0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch
+
       # Rejected upstream, can be dropped when a fix for
       # https://github.com/mpeg5/xeve/pull/123 is in a version bump.
       ./0002-sse2neon-Cast-to-variable-type.patch
@@ -64,23 +61,20 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optional isDarwin (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");
 
   env.NIX_CFLAGS_COMPILE = builtins.toString (
-    builtins.map (w: "-Wno-" + w) (
-      [
-        # Patch addressing an if without a body was rejected upstream, third
-        # line-based comment in this thread, https://github.com/mpeg5/xeve/pull/122#pullrequestreview-2187744305
-        # Evaluate on version bump whether still necessary.
-        "empty-body"
+    builtins.map (w: "-Wno-" + w) [
+      # Patch addressing an if without a body was rejected upstream, third
+      # line-based comment in this thread, https://github.com/mpeg5/xeve/pull/122#pullrequestreview-2187744305
+      # Evaluate on version bump whether still necessary.
+      "empty-body"
+
+      # Evaluate on version bump whether still necessary.
+      "parentheses-equality"
+      "unknown-warning-option"
 
-        # Evaluate on version bump whether still necessary.
-        "parentheses-equality"
-        "unknown-warning-option"
-      ]
-      ++ (
-        # Fixed upstream in 325fd9f94f3fdf0231fa931a31ebb72e63dc3498 but might
-        # change behavior, therefore opted to leave it out for now.
-        lib.optional (!lib.versionOlder "0.5.0" finalAttrs.version) "for-loop-analysis"
-      )
-    )
+      # Fixed upstream in 325fd9f94f3fdf0231fa931a31ebb72e63dc3498 but might
+      # change behavior, therefore opted to leave it out for now.
+      "for-loop-analysis"
+    ]
   );
 
   postInstall = ''
