From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/72] Properly target version in macOS release (#41)
Date: Tue, 01 Apr 2025 12:37:20 +0000
Message-ID: <395161.patch.01cb090c27fe@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/01cb090c27fe10466dcf9df03826363759f9f76c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml |  8 ++++----
 CMakePresets.json           | 14 ++++++++++++++
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 16ebd21c2057..c9c1c0097ba4 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -30,15 +30,15 @@ jobs:
             release_name: "windows-x64"
 
           - platform: macos-13
-            configure_preset: "default"
-            build_preset: "release"
+            configure_preset: "macos"
+            build_preset: "macos-release"
             release_name: "macos-x64"
             cc: "/usr/local/opt/llvm/bin/clang"
             cxx: "/usr/local/opt/llvm/bin/clang++"
 
           - platform: macos-14
-            configure_preset: "default"
-            build_preset: "release"
+            configure_preset: "macos"
+            build_preset: "macos-release"
             release_name: "macos-arm64"
             cc: "/opt/homebrew/opt/llvm/bin/clang"
             cxx: "/opt/homebrew/opt/llvm/bin/clang++"
diff --git a/CMakePresets.json b/CMakePresets.json
index 14d3b3098ad6..887ca80415bb 100644
--- a/CMakePresets.json
+++ b/CMakePresets.json
@@ -37,6 +37,15 @@
         "VCPKG_TARGET_TRIPLET": "$env{Platform}-windows-static"
       }
     },
+    {
+      "name": "macos",
+      "inherits": [
+        "default"
+      ],
+      "cacheVariables": {
+        "VCPKG_OSX_DEPLOYMENT_TARGET": "13.3"
+      }
+    },
     {
       "name": "tests",
       "inherits": [
@@ -68,6 +77,11 @@
       "configurePreset": "windows-static",
       "configuration": "Release"
     },
+    {
+      "name": "macos-release",
+      "configurePreset": "macos",
+      "configuration": "Release"
+    },
     {
       "name": "debug-tests",
       "configurePreset": "tests",
