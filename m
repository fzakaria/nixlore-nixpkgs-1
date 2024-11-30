From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pytest-xdist: simplify setup hook
Date: Sat, 30 Nov 2024 14:46:37 +0000
Message-ID: <360450.patch.0cd7dfa96ceb@nixpkgs.nixlore.dev>
In-Reply-To: <360450@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450/commits/0cd7dfa96cebfa474b0670ad1810b620cbe7ff93
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reasoning as commit before.
---
 .../python-modules/pytest-xdist/setup-hook.sh  | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
index 9819e0d3ec7d..8600ce998acc 100644
--- a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
+++ b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
@@ -4,21 +4,7 @@ pytestXdistHook() {
     )
 }
 
-# the flags should be added before pytestCheckHook runs so
-# until we have dependency mechanism in generic builder, we need to use this ugly hack.
-
 if [ -z "${dontUsePytestXdist-}" ] && [ -z "${dontUsePytestCheck-}" ]; then
-    if [[ " ${preDistPhases[*]:-} " =~ " pytestCheckPhase " ]]; then
-        _preDistPhases="${preDistPhases[*]} "
-        _preDistPhases="${_preDistPhases/ pytestCheckPhase / pytestXdistHook pytestCheckPhase }"
-        if [[ -n "${__structuredAttrs-}" ]]; then
-            preDistPhases=()
-        else
-            preDistPhases=""
-        fi
-        appendToVar preDistPhases $_preDistPhases
-        unset _preDistPhases
-    else
-        appendToVar preDistPhases pytestXdistHook
-    fi
+    # The flags should be added before pytestCheckHook runs in preDistPhases.
+    preInstallCheckHooks+=(pytestXdistHook)
 fi
