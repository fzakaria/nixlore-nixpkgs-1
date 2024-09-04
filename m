From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] gn: support structuredAttrs in setup hook
Date: Wed, 04 Sep 2024 20:56:54 +0000
Message-ID: <339622.patch.544b981c3eb5@nixpkgs.nixlore.dev>
In-Reply-To: <339622@nixpkgs.nixlore.dev>
References: <339622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339622/commits/544b981c3eb5f65ed8d56e98ee7d526a1322c4ae
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested v8 with and without __structuredAttrs.
---
 pkgs/development/tools/build-managers/gn/setup-hook.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gn/setup-hook.sh b/pkgs/development/tools/build-managers/gn/setup-hook.sh
index 850f18948cad..9f52f7778b9b 100644
--- a/pkgs/development/tools/build-managers/gn/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gn/setup-hook.sh
@@ -1,9 +1,12 @@
 gnConfigurePhase() {
     runHook preConfigure
 
-    echo "gn flags: $gnFlags ${gnFlagsArray[@]}"
+    local flagsArray=()
+    concatTo flagsArray gnFlags gnFlagsArray
 
-    gn gen out/Release --args="$gnFlags ${gnFlagsArray[@]}"
+    echoCmd 'gn flags' "${flagsArray[@]}"
+
+    gn gen out/Release --args="${flagsArray[*]}"
     cd out/Release/
 
     runHook postConfigure
