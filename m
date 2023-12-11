From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtbase: setup-hook: Don't override cmakeBuildType. Fixes #273632
Date: Mon, 11 Dec 2023 21:31:07 +0000
Message-ID: <273646.patch.324e9bcdea10@nixpkgs.nixlore.dev>
In-Reply-To: <273646@nixpkgs.nixlore.dev>
References: <273646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273646/commits/324e9bcdea106bb7e93a695923b648a2eb2f89d5
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 6 +++---
 pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 1b57d676e1fc..4d5d4d7e19e7 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -23,11 +23,11 @@ if [ -z "@debug@" ]; then
 fi
 
 # Integration with CMake:
-# Set the CMake build type corresponding to how qtbase was built.
+# If the CMake build type is not set explicitly, set it to how qtbase was built.
 if [ -n "@debug@" ]; then
-    cmakeBuildType="Debug"
+    cmakeBuildType=${cmakeBuildType:-Debug}
 else
-    cmakeBuildType="Release"
+    cmakeBuildType=${cmakeBuildType:-Release}
 fi
 
 providesQtRuntime() {
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 9bc68e6cd3d6..856dbee981d0 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -22,11 +22,11 @@ else # Only set up Qt once.
     fi
 
     # Integration with CMake:
-    # Set the CMake build type corresponding to how qtbase was built.
+    # If the CMake build type is not set explicitly, set it to how qtbase was built.
     if [ -n "@debug@" ]; then
-        cmakeBuildType="Debug"
+        cmakeBuildType=${cmakeBuildType:-Debug}
     else
-        cmakeBuildType="Release"
+        cmakeBuildType=${cmakeBuildType:-Release}
     fi
 
     # Build tools are often confused if QMAKE is unset.
