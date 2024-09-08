From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] gradle: support structuredAttrs in setup hook
Date: Sun, 08 Sep 2024 20:27:53 +0000
Message-ID: <340592.patch.e6ca54fdedb1@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/e6ca54fdedb1b3b8a72fd9fb9adc7cf4ecb1d447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested atlauncher with and without structuredAttrs.
---
 pkgs/development/tools/build-managers/gradle/setup-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
index a16742414b12..6c9c927f0c45 100644
--- a/pkgs/development/tools/build-managers/gradle/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
@@ -29,7 +29,9 @@ gradleConfigureHook() {
 }
 
 gradle() {
-    command gradle $gradleFlags "${gradleFlagsArray[@]}" "$@"
+    local flagsArray=()
+    concatTo flagsArray gradleFlags gradleFlagsArray
+    command gradle "${flagsArray[@]}" "$@"
 }
 
 gradleBuildPhase() {
