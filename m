From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.pytestCheckHook: append disableTests flags after disabledTestPaths flags
Date: Mon, 03 Mar 2025 00:09:49 +0000
Message-ID: <386513.patch.6bdb735bbe97@nixpkgs.nixlore.dev>
In-Reply-To: <386513@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513/commits/6bdb735bbe97c94b9a8191259effca71c741c746
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pytest-check-hook.sh       | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index ff95f73ba20c..1696b180b3f6 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -9,10 +9,6 @@ function pytestCheckPhase() {
 
     # Compose arguments
     local -a flagsArray=(-m pytest)
-    if [ -n "${disabledTests[*]-}" ]; then
-        disabledTestsString="not $(concatStringsSep " and not " disabledTests)"
-        flagsArray+=(-k "$disabledTestsString")
-    fi
 
     local -a _pathsArray=()
     concatTo _pathsArray disabledTestPaths
@@ -30,6 +26,11 @@ EOF
         flagsArray+=("--ignore-glob=$path")
     done
 
+    if [ -n "${disabledTests[*]-}" ]; then
+        disabledTestsString="not $(concatStringsSep " and not " disabledTests)"
+        flagsArray+=(-k "$disabledTestsString")
+    fi
+
     # Compatibility layer to the obsolete pytestFlagsArray
     eval "flagsArray+=(${pytestFlagsArray[*]-})"
 
