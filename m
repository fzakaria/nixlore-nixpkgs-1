From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glib: setup-hook: glibPreFixupPhase -> glibPostInstallHook
Date: Sat, 30 Nov 2024 14:46:34 +0000
Message-ID: <360450.patch.e7ed4bfa74b8@nixpkgs.nixlore.dev>
In-Reply-To: <360450@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450/commits/e7ed4bfa74b8a19e004d253196546ddfb3302507
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids complicated logic to make sure the preFixupPhase is in the
right place relative to gappsWrapperArgsHook. What glib's hook is doing
here ultimately belons to the install phase anyway.
---
 pkgs/development/libraries/glib/setup-hook.sh | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
index 9eabf8a679a9..40336f297283 100644
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ b/pkgs/development/libraries/glib/setup-hook.sh
@@ -14,7 +14,7 @@ glibPreInstallPhase() {
 }
 appendToVar preInstallPhases glibPreInstallPhase
 
-glibPreFixupPhase() {
+glibPostInstallHook() {
     # Move gschemas in case the install flag didn't help
     if [ -d "$prefix/share/glib-2.0/schemas" ]; then
         mkdir -p "${!outputLib}/share/gsettings-schemas/$name/glib-2.0"
@@ -25,10 +25,7 @@ glibPreFixupPhase() {
 }
 
 # gappsWrapperArgsHook expects GSETTINGS_SCHEMAS_PATH variable to be set by this.
-# Until we have dependency mechanism in generic builder, we need to use this ugly hack.
-if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
-    preFixupPhases+=" "
-    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / glibPreFixupPhase gappsWrapperArgsHook }"
-else
-    preFixupPhases+=" glibPreFixupPhase"
-fi
+# Until we have dependency mechanism in generic builder, we need to use this hack.
+# This relies on the fact that postInstallHooks are run *after* postInstall passed to
+# mkDerivation.
+postInstallHooks+=(glibPostInstallHook)
