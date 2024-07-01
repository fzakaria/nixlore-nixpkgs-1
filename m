From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: add --special-arg / --special-argstr
Date: Mon, 01 Jul 2024 05:10:20 +0000
Message-ID: <323720.patch.418d793cd14e@nixpkgs.nixlore.dev>
In-Reply-To: <323720@nixpkgs.nixlore.dev>
References: <323720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323720/commits/418d793cd14e5b3e624a6183c56715e29283f323
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/default.nix                             |  3 ++-
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 20 +++++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/default.nix b/nixos/default.nix
index 6beb4cd3a7df..50ff3dea4a04 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -1,11 +1,12 @@
 { configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>
 , system ? builtins.currentSystem
+, specialArgs ? {}
 }:
 
 let
 
   eval = import ./lib/eval-config.nix {
-    inherit system;
+    inherit system specialArgs;
     modules = [ configuration ];
   };
 
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index fb7c8b2322a7..4823076f4ece 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -36,6 +36,7 @@ verboseScript=
 noFlake=
 installBootloader=
 json=
+specialArgs=()
 
 # log the given argument to stderr
 log() {
@@ -97,6 +98,16 @@ while [ "$#" -gt 0 ]; do
         k="$1"; shift 1
         extraBuildFlags+=("$i" "$j" "$k")
         ;;
+      --special-arg)
+        j="$1"; shift 1
+        k="$1"; shift 1
+        specialArgs+=(--arg "$j" "$k")
+        ;;
+      --special-argstr)
+        j="$1"; shift 1
+        k="$1"; shift 1
+        specialArgs+=(--argstr "$j" "$k")
+        ;;
       --fast)
         buildNix=
         fast=1
@@ -333,6 +344,15 @@ nixFlakeBuild() {
 }
 
 
+# Convert special args to a single argument.
+if [[ "${#specialArgs[@]}" -gt 0 ]]; then
+    extraBuildFlags+=(
+        --arg
+        specialArgs
+        "$(nix-instantiate --eval --strict --expr '{ ... }@args: args' "${specialArgs[@]}")"
+    )
+fi
+
 if [ -z "$action" ]; then showSyntax; fi
 
 # Only run shell scripts from the Nixpkgs tree if the action is
