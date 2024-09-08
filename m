From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] swiftpm: shellcheck setup hook
Date: Sun, 08 Sep 2024 20:27:52 +0000
Message-ID: <340592.patch.fc37487ab215@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/fc37487ab215e7df8e73f9b2a07cb455c1071b1c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/swiftpm/setup-hook.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
index 24408ce0a143..260d874ebfd7 100644
--- a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
+++ b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 # Build using 'swift-build'.
 swiftpmBuildPhase() {
     runHook preBuild
@@ -8,7 +10,7 @@ swiftpmBuildPhase() {
     fi
 
     local flagsArray=(
-        -j $buildCores
+        -j "$buildCores"
         -c "${swiftpmBuildConfig-release}"
     )
     concatTo flagsArray swiftpmFlags swiftpmFlagsArray
@@ -33,7 +35,7 @@ swiftpmCheckPhase() {
     fi
 
     local flagsArray=(
-        -j $buildCores
+        -j "$buildCores"
         -c "${swiftpmBuildConfig-release}"
     )
     concatTo flagsArray swiftpmFlags swiftpmFlagsArray
