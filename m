From: "Alexandru Tocar" <at@myquiet.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.hook: do not print empty lines in build output
Date: Sat, 19 Apr 2025 14:33:09 +0000
Message-ID: <400090.patch.8b64942df039@nixpkgs.nixlore.dev>
In-Reply-To: <400090@nixpkgs.nixlore.dev>
References: <400090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400090/commits/8b64942df039ea3f068a8dae5ae7e0d3b2f7b4f5
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/setup-hook.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
index 0053c5997da6..1b5c13cf3edc 100644
--- a/pkgs/development/compilers/zig/setup-hook.sh
+++ b/pkgs/development/compilers/zig/setup-hook.sh
@@ -16,7 +16,7 @@ function zigBuildPhase {
         zigBuildFlags zigBuildFlagsArray
 
     echoCmd 'zig build flags' "${flagsArray[@]}"
-    zig build "${flagsArray[@]}"
+    TERM=dumb zig build "${flagsArray[@]}" --verbose
 
     runHook postBuild
 }
@@ -29,7 +29,7 @@ function zigCheckPhase {
         zigCheckFlags zigCheckFlagsArray
 
     echoCmd 'zig check flags' "${flagsArray[@]}"
-    zig build test "${flagsArray[@]}"
+    TERM=dumb zig build test "${flagsArray[@]}" --verbose
 
     runHook postCheck
 }
@@ -48,7 +48,7 @@ function zigInstallPhase {
     fi
 
     echoCmd 'zig install flags' "${flagsArray[@]}"
-    zig build install "${flagsArray[@]}"
+    TERM=dumb zig build install "${flagsArray[@]}" --verbose
 
     runHook postInstall
 }
