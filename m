From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] xcbuild: support structuredAttrs in setup hook
Date: Sun, 08 Sep 2024 20:27:54 +0000
Message-ID: <340592.patch.3d22a7268120@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/3d22a726812072354c4a4046018b2a302946d72a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested darwin.libutil with and without structuredAttrs.
---
 pkgs/development/tools/xcbuild/setup-hook.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/xcbuild/setup-hook.sh b/pkgs/development/tools/xcbuild/setup-hook.sh
index f4b5abf2d8d3..cd8bfa59f1fb 100644
--- a/pkgs/development/tools/xcbuild/setup-hook.sh
+++ b/pkgs/development/tools/xcbuild/setup-hook.sh
@@ -3,9 +3,12 @@ xcbuildBuildPhase() {
 
     runHook preBuild
 
-    echo "running xcodebuild"
+    local flagsArray=()
+    concatTo flagsArray xcbuildFlags
 
-    xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates $xcbuildFlags build
+    echoCmd 'running xcodebuild' "${flagsArray[@]}"
+
+    xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates "${flagsArray[@]}" build
 
     runHook postBuild
 }
