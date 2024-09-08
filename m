From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] swiftpm: support structuredAttrs in setup hook
Date: Sun, 08 Sep 2024 20:27:51 +0000
Message-ID: <340592.patch.9df84d4c9a57@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/9df84d4c9a57dfc0e34874816b96e3a8e995516b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently no problematic package using multiple swiftpmFlags in nixpkgs
to test.
---
 pkgs/development/compilers/swift/swiftpm/setup-hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
index 160fbb1ccca3..24408ce0a143 100644
--- a/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
+++ b/pkgs/development/compilers/swift/swiftpm/setup-hook.sh
@@ -10,8 +10,8 @@ swiftpmBuildPhase() {
     local flagsArray=(
         -j $buildCores
         -c "${swiftpmBuildConfig-release}"
-        $swiftpmFlags "${swiftpmFlagsArray[@]}"
     )
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
 
     echoCmd 'build flags' "${flagsArray[@]}"
     TERM=dumb swift-build "${flagsArray[@]}"
@@ -35,8 +35,8 @@ swiftpmCheckPhase() {
     local flagsArray=(
         -j $buildCores
         -c "${swiftpmBuildConfig-release}"
-        $swiftpmFlags "${swiftpmFlagsArray[@]}"
     )
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
 
     echoCmd 'check flags' "${flagsArray[@]}"
     TERM=dumb swift-test "${flagsArray[@]}"
@@ -53,8 +53,8 @@ fi
 swiftpmBinPath() {
     local flagsArray=(
         -c "${swiftpmBuildConfig-release}"
-        $swiftpmFlags "${swiftpmFlagsArray[@]}"
     )
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
 
     swift-build --show-bin-path "${flagsArray[@]}"
 }
