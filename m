From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gobject-introspection: setup-hook: move giDiscoverSelf to postInstallHook
Date: Sat, 30 Nov 2024 14:46:35 +0000
Message-ID: <360450.patch.2a887396513a@nixpkgs.nixlore.dev>
In-Reply-To: <360450@nixpkgs.nixlore.dev>
References: <360450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360450/commits/2a887396513a5cd369d6913d15db5b7ccf56d54b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reasoning as commit before.
---
 .../libraries/gobject-introspection/setup-hook.sh        | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
index 50571a8f914d..ee048867a278 100644
--- a/pkgs/development/libraries/gobject-introspection/setup-hook.sh
+++ b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
@@ -19,13 +19,8 @@ giDiscoverSelf() {
 }
 
 # gappsWrapperArgsHook expects GI_TYPELIB_PATH variable to be set by this.
-# Until we have dependency mechanism in generic builder, we need to use this ugly hack.
-if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
-    preFixupPhases+=" "
-    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / giDiscoverSelf gappsWrapperArgsHook }"
-else
-    preFixupPhases+=" giDiscoverSelf"
-fi
+# Until we have dependency mechanism in generic builder, we need to use this hack.
+postInstallHooks+=(giDiscoverSelf)
 
 _multioutMoveGlibGir() {
   moveToOutput share/gir-1.0 "${!outputDev}"
