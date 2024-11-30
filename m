From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pytest-forked: simplify setup hook
Date: Sat, 30 Nov 2024 14:46:36 +0000
Message-ID: <360450.patch.54f045716d34@nixpkgs.nixlore.dev>
In-Reply-To: <360450@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450/commits/54f045716d34649a316b3d792b069f6529d7ecc9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make sure that pytest-forked's setup hook runs before the
pytestCheckPhase. Instead of mangling the preDistPhases in a complex
way, we can just set our environment variables in postInstallCheckHook,
which is run right before all preDistPhases.
---
 .../python-modules/pytest-forked/setup-hook.sh | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-forked/setup-hook.sh b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
index 0eff690e9079..88ccd0aac171 100644
--- a/pkgs/development/python-modules/pytest-forked/setup-hook.sh
+++ b/pkgs/development/python-modules/pytest-forked/setup-hook.sh
@@ -12,21 +12,7 @@ pytestForkedHook() {
     fi
 }
 
-# the flags should be added before pytestCheckHook runs so
-# until we have dependency mechanism in generic builder, we need to use this ugly hack.
-
 if [ -z "${dontUsePytestForked-}" ] && [ -z "${dontUsePytestCheck-}" ]; then
-    if [[ " ${preDistPhases[*]:-} " =~ " pytestCheckPhase " ]]; then
-        _preDistPhases="${preDistPhases[*]} "
-        _preDistPhases="${_preDistPhases/ pytestCheckPhase / pytestForkedHook pytestCheckPhase }"
-        if [[ -n "${__structuredAttrs-}" ]]; then
-            preDistPhases=()
-        else
-            preDistPhases=""
-        fi
-        appendToVar preDistPhases $_preDistPhases
-        unset _preDistPhases
-    else
-        appendToVar preDistPhases pytestForkedHook
-    fi
+    # The flags should be added before pytestCheckHook runs in preDistPhases.
+    postInstallCheckHooks+=(pytestForkedHook)
 fi
