From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] versionCheckHook: ignore echoed store paths
Date: Fri, 16 Aug 2024 15:26:40 +0000
Message-ID: <335142.patch.393e96619403@nixpkgs.nixlore.dev>
In-Reply-To: <335142@nixpkgs.nixlore.dev>
References: <335142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335142/commits/393e966194039c3655bd75570e74ae8696640461
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure the hook will catch cases where the --version or --help output
prints the installation dir or something alike that includes the
builtins.storeDir, and later on the `${pname}-${version}` string. Could
have avoided #334245 which was a fixup for #330456.
---
 pkgs/by-name/ve/versionCheckHook/hook.sh     | 1 +
 pkgs/by-name/ve/versionCheckHook/package.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 4ff808a6da51..88a046b552ee 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -5,6 +5,7 @@ _handleCmdOutput(){
         --argv0="$(basename "$1")" \
         --ignore-environment \
         "$@" 2>&1 \
+        | sed -e 's|@storeDir@/[^/ ]*/|{{storeDir}}/|g' \
         || true)"
     if [[ "$versionOutput" =~ "$version" ]]; then
         echoPrefix="Successfully managed to"
diff --git a/pkgs/by-name/ve/versionCheckHook/package.nix b/pkgs/by-name/ve/versionCheckHook/package.nix
index ed35384d7960..d5039db3f219 100644
--- a/pkgs/by-name/ve/versionCheckHook/package.nix
+++ b/pkgs/by-name/ve/versionCheckHook/package.nix
@@ -5,6 +5,9 @@
 
 makeSetupHook {
   name = "version-check-hook";
+  substitutions = {
+    storeDir = builtins.storeDir;
+  };
   meta = {
     description = "Lookup for $version in the output of --help and --version";
     maintainers = with lib.maintainers; [ doronbehar ];
