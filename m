From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] gn: shellcheck setup hook
Date: Sun, 01 Sep 2024 16:04:22 +0000
Message-ID: <338840.patch.5b370227d11e@nixpkgs.nixlore.dev>
In-Reply-To: <338840@nixpkgs.nixlore.dev>
References: <338840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338840/commits/5b370227d11ee87fc308fb9165813acb5626f9f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gn/setup-hook.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gn/setup-hook.sh b/pkgs/development/tools/build-managers/gn/setup-hook.sh
index 9f52f7778b9b..f459e979aa0f 100644
--- a/pkgs/development/tools/build-managers/gn/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gn/setup-hook.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 gnConfigurePhase() {
     runHook preConfigure
 
@@ -7,11 +9,12 @@ gnConfigurePhase() {
     echoCmd 'gn flags' "${flagsArray[@]}"
 
     gn gen out/Release --args="${flagsArray[*]}"
+    # shellcheck disable=SC2164
     cd out/Release/
 
     runHook postConfigure
 }
 
-if [ -z "${dontUseGnConfigure-}" -a -z "${configurePhase-}" ]; then
+if [ -z "${dontUseGnConfigure-}" ] && [ -z "${configurePhase-}" ]; then
     configurePhase=gnConfigurePhase
 fi
