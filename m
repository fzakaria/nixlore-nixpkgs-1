From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] deno.fetchDeps: init
Date: Fri, 22 Nov 2024 18:23:01 +0000
Message-ID: <358223.patch.6bbc27f21845@nixpkgs.nixlore.dev>
In-Reply-To: <358223@nixpkgs.nixlore.dev>
References: <358223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358223/commits/6bbc27f21845ac19c85082d67a3def6d4e257560
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/fetch-deps/default.nix | 107 ++++++++++++++++++++
 pkgs/by-name/de/deno/package.nix            |   7 +-
 2 files changed, 112 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/de/deno/fetch-deps/default.nix

diff --git a/pkgs/by-name/de/deno/fetch-deps/default.nix b/pkgs/by-name/de/deno/fetch-deps/default.nix
new file mode 100644
index 000000000000..01817a1b394b
--- /dev/null
+++ b/pkgs/by-name/de/deno/fetch-deps/default.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  deno,
+  jq,
+}:
+{
+  hash ? "",
+  pname,
+  denoLock ? "",
+  denoJson ? "",
+  denoEntrypoints ? [ ],
+  preDenoInstall ? "",
+  denoInstallFlags ? [ ],
+  ...
+}@args:
+let
+  args' = builtins.removeAttrs args [
+    "hash"
+    "pname"
+  ];
+in
+stdenv.mkDerivation (
+  args'
+  // {
+    name = "${pname}-deno-deps";
+
+    nativeBuildInputs = [
+      deno
+      jq
+    ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    denoInstallFlags =
+      (lib.cli.toGNUCommandLine { } {
+        vendor = true;
+        frozen = true;
+        node-modules-dir = true;
+        entrypoint = if denoEntrypoints == [ ] then null else denoEntrypoints;
+      })
+      ++ denoInstallFlags;
+
+    inherit denoLock denoJson denoEntrypoints;
+
+    installPhase = ''
+      export DENO_DIR=$(mktemp -d)
+      export DENO_NO_UPDATE_CHECK=true
+
+      if [[ -z "$denoLock" ]]; then
+        echo "autodetecting lock file"
+      else
+        if [[ ! -f "$denoLock" ]]; then
+          echo "error: lock file '$denoLock' is specified but not found" >&2
+          exit 1
+        fi
+        cp "$denoLock" deno.lock
+      fi
+
+      if [[ -z "$denoJson" ]]; then
+        echo "autodetecting Deno config"
+      else
+        if [[ ! -f "$denoJson" ]]; then
+          echo "error: Deno config '$denoJson' is specified but not found" >&2
+          exit 1
+        fi
+        cp "$denoJson" deno.json
+      fi
+
+      for entrypoint in "''${denoEntrypoints[@]}"; do
+        if [[ -n "$entrypoint" && ! -f "$entrypoint" ]]; then
+          echo "error: entrypoint '$entrypoint' is specified but not found" >&2
+          exit 1
+        fi
+      done
+
+      ${preDenoInstall}
+
+      deno install ''${denoInstallFlags[@]}
+
+      # Remove redundant & unreproducible files
+      rm -f node_modules/.deno/.deno.lock{,.poll}
+
+      # TODO: I'm not exactly sure if this is necessary anymore
+      if [[ -f vendor/manifest.json ]]; then
+        jq -S '.' vendor/manifest.json > vendor/manifest.json.tmp
+        mv vendor/manifest.json.tmp vendor/manifest.json
+      fi
+
+
+      mkdir -p $out
+      [[ -d node_modules ]] && cp -a node_modules -t $out || true
+      [[ -d vendor ]] && cp -a vendor -t $out || true
+      [[ -n deno.json ]] && cp deno.json -t $out || true
+      [[ -n deno.lock ]] && cp deno.lock -t $out || true
+    '';
+
+    dontFixup = true;
+
+    outputHash = hash;
+    outputHashMode = "recursive";
+  }
+  // lib.optionalAttrs (hash == "") {
+    outputHashAlgo = "sha256";
+  }
+)
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index ae16f88a4e85..71fee5829ff0 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -83,8 +83,11 @@ rustPlatform.buildRustPackage rec {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = ./update/update.ts;
-  passthru.tests = callPackage ./tests { };
+  passthru = {
+    updateScript = ./update/update.ts;
+    tests = callPackage ./tests { };
+    fetchDeps = callPackage ./fetch-deps { };
+  };
 
   meta = with lib; {
     homepage = "https://deno.land/";
