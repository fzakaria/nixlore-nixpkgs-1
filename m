From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apple-sdk: Add phase to split man pages into a separate output
Date: Sun, 18 May 2025 19:39:25 +0000
Message-ID: <408480.patch.96f3d39315bd@nixpkgs.nixlore.dev>
In-Reply-To: <408480@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480/commits/96f3d39315bdcb85df277d58bfb6f50c4b6d7116
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../common/split-man-pages-output.nix         | 29 +++++++++++++++++++
 pkgs/by-name/ap/apple-sdk/package.nix         | 12 ++++----
 2 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix

diff --git a/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix b/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix
new file mode 100644
index 000000000000..892e60f495fa
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/common/split-man-pages-output.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+}:
+
+self: super: {
+  # The SDK includes man pages for basic command-line utilities
+  # shipped with macOS as well as others that may conflict with
+  # those provided by Nixpkgs.
+  #
+  # We split them out into a separate output to prevent poluting
+  # devShells. Furthermore, we name this output `sdkman` rather than
+  # the regular `man`/`devman` in preparation for this issue being
+  # solved:
+  #
+  # <https://github.com/NixOS/nix/issues/9550>
+  outputs = (super.outputs or [ "out" ]) ++ [ "sdkman" ];
+  outputMan = "sdkman";
+
+  buildPhase =
+    super.buildPhase or ""
+    + ''
+      if [[ -d "usr/share/man" ]]; then
+        echo "Moving man pages to sdkman output"
+        mkdir -p "$sdkman/share"
+        mv usr/share/man $sdkman/share/
+      fi
+    '';
+}
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 8eb9686de16a..55d559201977 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -23,12 +23,10 @@ in
 
 let
   sdkInfo =
-    {
-      includeMan = lib.toInt (lib.versions.major sdkVersion) >= 15;
-    }
-    // sdkVersions.${darwinSdkMajorVersion}
+    sdkVersions.${darwinSdkMajorVersion}
       or (lib.throw "Unsupported SDK major version: ${darwinSdkMajorVersion}");
   sdkVersion = sdkInfo.version;
+  src = fetchSDK sdkInfo;
 
   fetchSDK = callPackage ./common/fetch-sdk.nix { };
 
@@ -41,6 +39,9 @@ let
       (callPackage ./common/remove-disallowed-packages.nix { })
       (callPackage ./common/process-stubs.nix { })
     ]
+    ++ lib.optionals (src.passthru.includeMan) [
+      (callPackage ./common/split-man-pages-output.nix { })
+    ]
     # Avoid infinite recursions by not propagating certain packages, so they can themselves build with the SDK.
     ++ lib.optionals (!enableBootstrap) [
       (callPackage ./common/propagate-inputs.nix { })
@@ -56,8 +57,7 @@ stdenvNoCC.mkDerivation (
   lib.extends phases (finalAttrs: {
     pname = "apple-sdk";
     inherit (sdkInfo) version;
-
-    src = fetchSDK sdkInfo;
+    inherit src;
 
     dontConfigure = true;
 
