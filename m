From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcbuild: suppress warnings for unknown keys
Date: Tue, 05 Nov 2024 19:41:01 +0000
Message-ID: <353893.patch.7ae8a1e519de@nixpkgs.nixlore.dev>
In-Reply-To: <353893@nixpkgs.nixlore.dev>
References: <353893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353893/commits/7ae8a1e519de8d316830a73f119c2e19234d7a58
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer SDKs have keys that xcbuild doesn’t recognize. These warnings
generate a lot of noise, especially when `xcrun` is used in an
interactive session, so suppress them.
---
 pkgs/by-name/xc/xcbuild/package.nix           |  2 +
 ...ork-bomb-when-searching-system-paths.patch | 47 -------------------
 .../Suppress-unknown-key-warnings.patch       | 26 ++++++++++
 3 files changed, 28 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/xc/xcbuild/patches/Avoid-fork-bomb-when-searching-system-paths.patch
 create mode 100644 pkgs/by-name/xc/xcbuild/patches/Suppress-unknown-key-warnings.patch

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index 8b8571d4a039..fc5e79830664 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -82,6 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/includes.patch
     # Prevent xcrun from recursively invoking itself but still find native toolchain binaries
     ./patches/Use-system-toolchain-for-usr-bin.patch
+    # Suppress warnings due to newer SDKs with unknown keys
+    ./patches/Suppress-unknown-key-warnings.patch
   ];
 
   prePatch = ''
diff --git a/pkgs/by-name/xc/xcbuild/patches/Avoid-fork-bomb-when-searching-system-paths.patch b/pkgs/by-name/xc/xcbuild/patches/Avoid-fork-bomb-when-searching-system-paths.patch
deleted file mode 100644
index bad8621e4b8c..000000000000
--- a/pkgs/by-name/xc/xcbuild/patches/Avoid-fork-bomb-when-searching-system-paths.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/Libraries/xcsdk/Tools/xcrun.cpp b/Libraries/xcsdk/Tools/xcrun.cpp
-index 9d6d4576d7..7400267c2b 100644
---- a/Libraries/xcsdk/Tools/xcrun.cpp
-+++ b/Libraries/xcsdk/Tools/xcrun.cpp
-@@ -23,6 +23,8 @@
- #include <process/DefaultUser.h>
- #include <pbxsetting/Type.h>
- 
-+#include <algorithm>
-+
- using libutil::DefaultFilesystem;
- using libutil::Filesystem;
- using libutil::FSUtil;
-@@ -398,6 +400,8 @@
-             fprintf(stderr, "\n");
-         }
- 
-+        std::unordered_map<std::string, std::string> environment = processContext->environmentVariables();
-+
-         /*
-          * Collect search paths for the tool.
-          * Can be in toolchains, target (if one is provided), developer root,
-@@ -408,6 +412,15 @@
-         executablePaths.insert(executablePaths.end(), defaultExecutablePaths.begin(), defaultExecutablePaths.end());
- 
-         /*
-+         * Don’t look for tools in `/usr/bin` because it can cause an infinite recursion when `xcrun` finds a shim
-+         * that tries to invoke `xcrun` to run the tool.
-+         */
-+        executablePaths.erase(
-+            std::remove(executablePaths.begin(), executablePaths.end(), "/usr/bin"),
-+            executablePaths.end()
-+        );
-+
-+        /*
-          * Find the tool to execute.
-          */
-         ext::optional<std::string> executable = filesystem->findExecutable(*options.tool(), executablePaths);
-@@ -428,8 +441,6 @@
-         } else {
-             /* Run is the default. */
- 
--            std::unordered_map<std::string, std::string> environment = processContext->environmentVariables();
--
-             if (target != nullptr) {
-                 /*
-                  * Update effective environment to include the target path.
diff --git a/pkgs/by-name/xc/xcbuild/patches/Suppress-unknown-key-warnings.patch b/pkgs/by-name/xc/xcbuild/patches/Suppress-unknown-key-warnings.patch
new file mode 100644
index 000000000000..c101e9ca722e
--- /dev/null
+++ b/pkgs/by-name/xc/xcbuild/patches/Suppress-unknown-key-warnings.patch
@@ -0,0 +1,26 @@
+diff --git a/Libraries/xcsdk/Sources/SDK/Product.cpp b/Libraries/xcsdk/Sources/SDK/Product.cpp
+index f291d475c7..bc339f567c 100644
+--- a/Libraries/xcsdk/Sources/SDK/Product.cpp
++++ b/Libraries/xcsdk/Sources/SDK/Product.cpp
+@@ -33,7 +33,7 @@
+     auto PBV  = unpack.cast <plist::String> ("ProductBuildVersion");
+     auto PC   = unpack.cast <plist::String> ("ProductCopyright");
+ 
+-    if (!unpack.complete(true)) {
++    if (!unpack.complete(false)) {
+         fprintf(stderr, "%s", unpack.errorText().c_str());
+     }
+ 
+diff --git a/Libraries/xcsdk/Sources/SDK/Target.cpp b/Libraries/xcsdk/Sources/SDK/Target.cpp
+index 523c1e4cbd..2197b1d6d1 100644
+--- a/Libraries/xcsdk/Sources/SDK/Target.cpp
++++ b/Libraries/xcsdk/Sources/SDK/Target.cpp
+@@ -86,7 +86,7 @@
+     /* Ignored: seems to be a typo. */
+     (void)unpack.cast <plist::String> ("isBaseSDK");
+ 
+-    if (!unpack.complete(true)) {
++    if (!unpack.complete(false)) {
+         fprintf(stderr, "%s", unpack.errorText().c_str());
+     }
+ 
