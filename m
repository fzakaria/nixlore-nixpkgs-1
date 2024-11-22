From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deno.setupHook: init
Date: Fri, 22 Nov 2024 20:53:59 +0000
Message-ID: <358252.patch.f75ba56dbbff@nixpkgs.nixlore.dev>
In-Reply-To: <358252@nixpkgs.nixlore.dev>
References: <358252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358252/commits/f75ba56dbbff160b11ec80d1fff80054e10b4508
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a simple setup hook that would add any fetched Deno deps to the
node_modules folder at the root source directory.
---
 pkgs/by-name/de/deno/hooks/setup-hook.sh | 36 ++++++++++++++++++++++++
 pkgs/by-name/de/deno/package.nix         |  6 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/de/deno/hooks/setup-hook.sh

diff --git a/pkgs/by-name/de/deno/hooks/setup-hook.sh b/pkgs/by-name/de/deno/hooks/setup-hook.sh
new file mode 100644
index 000000000000..43f6ad9dd0a6
--- /dev/null
+++ b/pkgs/by-name/de/deno/hooks/setup-hook.sh
@@ -0,0 +1,36 @@
+# shellcheck shell=bash
+
+denoConfigHook() {
+    echo "Executing denoConfigHook"
+
+    if [[ -n "${denoRoot-}" ]]; then
+      pushd "$denoRoot"
+    fi
+
+    if [[ -z "${denoDeps-}" ]]; then
+      echo "denoDeps not set - skipping"
+      exit 0
+    fi
+
+    export DENO_DIR=$(mktemp -d)
+
+    if [[ -d $denoDeps/node_modules ]]; then
+        cp -a $denoDeps/node_modules -t .
+        chmod -R +w node_modules
+
+        echo "Patching scripts"
+        patchShebangs node_modules/{*,.*}
+    fi
+
+    [[ -d $denoDeps/vendor ]] && cp -a $denoDeps/vendor -t . || true
+    [[ -f $denoDeps/deno.json ]] && cp $denoDeps/deno.json deno.json || true
+    [[ -f $denoDeps/deno.lock ]] && cp $denoDeps/deno.lock deno.lock || true
+
+    if [[ -n "${denoRoot-}" ]]; then
+      popd
+    fi
+
+    echo "Finished denoConfigHook"
+}
+
+postConfigureHooks+=(denoConfigHook)
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 71fee5829ff0..6a1d63cc036e 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -12,6 +12,8 @@
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
+  makeSetupHook,
+  deno,
 }:
 
 let
@@ -87,6 +89,10 @@ rustPlatform.buildRustPackage rec {
     updateScript = ./update/update.ts;
     tests = callPackage ./tests { };
     fetchDeps = callPackage ./fetch-deps { };
+    setupHook = makeSetupHook {
+      name = "deno-setup-hook";
+      propagatedBuildInputs = [ deno ];
+    } ./hooks/setup-hook.sh;
   };
 
   meta = with lib; {
