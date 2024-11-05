From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xcbuild: look in system toolchain for binaries on `/usr/bin`
Date: Tue, 05 Nov 2024 19:41:00 +0000
Message-ID: <353893.patch.c8df66973b39@nixpkgs.nixlore.dev>
In-Reply-To: <353893@nixpkgs.nixlore.dev>
References: <353893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353893/commits/c8df66973b396186ced7e81f0dd3e475bf77d3b8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `/usr/bin` from the search path of `xcrun` breaks running
system binaries from dev shells. This approach looks them up while
avoiding the recursive `xcrun` issue.
---
 pkgs/by-name/xc/xcbuild/package.nix           |  4 +-
 .../Use-system-toolchain-for-usr-bin.patch    | 80 +++++++++++++++++++
 2 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index 7b574aa91994..8b8571d4a039 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -80,8 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Add missing header for `abort`
     ./patches/includes.patch
-    # Prevent xcrun from recursively invoking itself
-    ./patches/Avoid-fork-bomb-when-searching-system-paths.patch
+    # Prevent xcrun from recursively invoking itself but still find native toolchain binaries
+    ./patches/Use-system-toolchain-for-usr-bin.patch
   ];
 
   prePatch = ''
diff --git a/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch b/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch
new file mode 100644
index 000000000000..9e8314235709
--- /dev/null
+++ b/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch
@@ -0,0 +1,80 @@
+diff --git a/Libraries/xcsdk/Tools/xcrun.cpp b/Libraries/xcsdk/Tools/xcrun.cpp
+index 9d6d4576d7..73aabc3d42 100644
+--- a/Libraries/xcsdk/Tools/xcrun.cpp
++++ b/Libraries/xcsdk/Tools/xcrun.cpp
+@@ -23,10 +23,14 @@
+ #include <process/DefaultUser.h>
+ #include <pbxsetting/Type.h>
+ 
++#include <algorithm>
++
+ using libutil::DefaultFilesystem;
+ using libutil::Filesystem;
+ using libutil::FSUtil;
+ 
++#define SYSTEM_DEVELOPER_DIR "/private/var/select/developer_dir"
++
+ class Options {
+ private:
+     ext::optional<bool>        _help;
+@@ -398,6 +402,8 @@
+             fprintf(stderr, "\n");
+         }
+ 
++        std::unordered_map<std::string, std::string> environment = processContext->environmentVariables();
++
+         /*
+          * Collect search paths for the tool.
+          * Can be in toolchains, target (if one is provided), developer root,
+@@ -408,10 +414,42 @@
+         executablePaths.insert(executablePaths.end(), defaultExecutablePaths.begin(), defaultExecutablePaths.end());
+ 
+         /*
++         * Remove `/usr/bin` from the search paths to avoid infinite recursions from stubs that try to invoke `xcrun`.
++         */
++        const auto originalSize = executablePaths.size();
++        auto result = executablePaths.erase(
++            std::remove(executablePaths.begin(), executablePaths.end(), "/usr/bin"),
++            executablePaths.end()
++        );
++
++        /*
+          * Find the tool to execute.
+          */
+         ext::optional<std::string> executable = filesystem->findExecutable(*options.tool(), executablePaths);
+         if (!executable) {
++            /*
++             * However, check for the system developer dir and look there if the binaries can’t be found in the store.
++             * This is done only if a binary is not found in the store to ensure those always take priority.
++             * Fixes https://github.com/NixOS/nixpkgs/issues/353875.
++             */
++            std::vector<std::string> toolchainPaths = { };
++            if (executablePaths.size() < originalSize && filesystem->exists(SYSTEM_DEVELOPER_DIR)) {
++                auto linkTarget = filesystem->readSymbolicLinkCanonical(SYSTEM_DEVELOPER_DIR);
++                if (linkTarget) {
++                    auto usrBinPath = FSUtil::NormalizePath(*linkTarget + "/usr/bin");
++                    if (filesystem->exists(usrBinPath)) {
++                        toolchainPaths.push_back(usrBinPath);
++                    }
++                    auto toolchainUsrBinPath = FSUtil::NormalizePath(*linkTarget + "/Toolchains/XcodeDefault.xctoolchain/usr/bin");
++                    if (filesystem->exists(toolchainUsrBinPath)) {
++                        toolchainPaths.push_back(toolchainUsrBinPath);
++                    }
++                }
++            }
++            executable = filesystem->findExecutable(*options.tool(), toolchainPaths);
++        }
++
++        if (!executable) {
+             fprintf(stderr, "error: tool '%s' not found\n", options.tool()->c_str());
+             return 1;
+         }
+@@ -428,8 +466,6 @@
+         } else {
+             /* Run is the default. */
+ 
+-            std::unordered_map<std::string, std::string> environment = processContext->environmentVariables();
+-
+             if (target != nullptr) {
+                 /*
+                  * Update effective environment to include the target path.
