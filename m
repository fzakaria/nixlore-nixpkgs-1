From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] deno.compileHook: init
Date: Fri, 22 Nov 2024 18:23:03 +0000
Message-ID: <358223.patch.47ebca5fe22f@nixpkgs.nixlore.dev>
In-Reply-To: <358223@nixpkgs.nixlore.dev>
References: <358223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358223/commits/47ebca5fe22ffc9566e7d2ec11245a9db0135716
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/hooks/compile-hook.sh | 51 ++++++++++++++++++++++
 pkgs/by-name/de/deno/package.nix           |  5 +++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/de/deno/hooks/compile-hook.sh

diff --git a/pkgs/by-name/de/deno/hooks/compile-hook.sh b/pkgs/by-name/de/deno/hooks/compile-hook.sh
new file mode 100644
index 000000000000..6db8f80a7f8a
--- /dev/null
+++ b/pkgs/by-name/de/deno/hooks/compile-hook.sh
@@ -0,0 +1,51 @@
+# shellcheck shell=bash
+
+denoCompileBuildPhase() {
+    export DENORT_BIN="@deno@/bin/denort"
+    export DENO_COMPILE_OUT=$(mktemp -d)
+
+    if [[ -z "${denoCompileEntrypoints[@]}" ]]; then
+        if [[ -z "${denoEntrypoints[@]}" ]]; then
+            echo "error: neither denoEntrypoints nor denoCompileEntrypoints is set - can't compile anything!" >&2
+            exit 1
+        fi
+
+        denoCompileEntrypoints=("${denoEntrypoints[@]}")
+    fi
+    for entrypoint in "${denoCompileEntrypoints[@]}"; do
+      if [[ -n "$entrypoint" && ! -f "$entrypoint" ]]; then
+        echo "error: entrypoint '$entrypoint' is specified but not found" >&2
+        exit 1
+      fi
+    done
+
+    deno compile \
+        --output $DENO_COMPILE_OUT/ \
+        --cached-only \
+        --vendor \
+        --node-modules-dir \
+        ${denoCompileFlags[@]} \
+        ${denoCompileEntrypoints[@]}
+
+    # `deno compile` works by inserting JavaScript in the data segments of the executables.
+    # Stripping them would just completely defeat the point and render the executable unusable.
+    for file in $DENO_COMPILE_OUT/*; do
+        stripExclude+=("${file#"$DENO_COMPILE_OUT/"}")
+    done
+}
+
+denoCompileInstallPhase() {
+    mkdir -p $out/bin
+    cp -a $DENO_COMPILE_OUT/. -t $out/bin
+}
+
+# Why don't we have any kind of dontDenoCompile flag? Because if you don't want to run `deno compile`,
+# you shouldn't include this hook in your nativeBuildInputs. Simple as.
+if [[ -z "${buildPhase-}" ]]; then
+    setOutputFlags=
+    buildPhase=denoCompileBuildPhase
+fi
+if [[ -z "${installPhase-}" ]]; then
+    setOutputFlags=
+    installPhase=denoCompileInstallPhase
+fi
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 6a1d63cc036e..9ddbd7f56484 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -93,6 +93,11 @@ rustPlatform.buildRustPackage rec {
       name = "deno-setup-hook";
       propagatedBuildInputs = [ deno ];
     } ./hooks/setup-hook.sh;
+    compileHook = makeSetupHook {
+      name = "deno-compile-hook";
+      propagatedBuildInputs = [ deno ];
+      substitutions.deno = deno;
+    } ./hooks/compile-hook.sh;
   };
 
   meta = with lib; {
