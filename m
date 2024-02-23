From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] losslesscut-bin: add passthru.updateScript
Date: Fri, 23 Feb 2024 19:09:36 +0000
Message-ID: <290953.patch.2a804872f0bb@nixpkgs.nixlore.dev>
In-Reply-To: <290953@nixpkgs.nixlore.dev>
References: <290953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290953/commits/2a804872f0bb786b72bb96201156c68d297f6cef
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide passthru.updateBinaryPackage also to generate
updateScript for such kind of packages.
---
 .../video/losslesscut-bin/default.nix         | 31 ++++---
 .../losslesscut-bin/update-binary-package.nix | 87 +++++++++++++++++++
 2 files changed, 105 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/applications/video/losslesscut-bin/update-binary-package.nix

diff --git a/pkgs/applications/video/losslesscut-bin/default.nix b/pkgs/applications/video/losslesscut-bin/default.nix
index 5fe8c8785a81..96aaff1e4bfa 100644
--- a/pkgs/applications/video/losslesscut-bin/default.nix
+++ b/pkgs/applications/video/losslesscut-bin/default.nix
@@ -39,17 +39,22 @@ in
   else if stdenv.hostPlatform.isDarwin then x86_64-dmg
   else if stdenv.hostPlatform.isCygwin then x86_64-windows
   else x86_64-appimage
-).overrideAttrs
-  (oldAttrs: {
-    passthru = (oldAttrs.passthru or { }) // {
-      inherit x86_64-appimage x86_64-dmg aarch64-dmg x86_64-windows;
+).overrideAttrs (finalAttrs: previousAttrs: {
+  passthru = (previousAttrs.passthru or { }) // {
+    inherit x86_64-appimage x86_64-dmg aarch64-dmg x86_64-windows;
+    updateBinaryPackage = callPackage ./update-binary-package.nix { };
+    updateScript = finalAttrs.passthru.updateBinaryPackage {
+      filesToOverride = [ (toString ./default.nix) ];
+      formatAttrNames = [ "x86_64-appimage" "x86_64-dmg" "aarch64-dmg" "x86_64-windows" ];
+      repoUrl = "https://github.com/mifi/lossless-cut";
     };
-    meta = oldAttrs.meta // {
-      platforms = lib.unique (
-        x86_64-appimage.meta.platforms
-          ++ x86_64-dmg.meta.platforms
-          ++ aarch64-dmg.meta.platforms
-          ++ x86_64-windows.meta.platforms
-      );
-    };
-  })
+  };
+  meta = previousAttrs.meta // {
+    platforms = lib.unique (
+      x86_64-appimage.meta.platforms
+        ++ x86_64-dmg.meta.platforms
+        ++ aarch64-dmg.meta.platforms
+        ++ x86_64-windows.meta.platforms
+    );
+  };
+})
diff --git a/pkgs/applications/video/losslesscut-bin/update-binary-package.nix b/pkgs/applications/video/losslesscut-bin/update-binary-package.nix
new file mode 100644
index 000000000000..40b9887f6dd5
--- /dev/null
+++ b/pkgs/applications/video/losslesscut-bin/update-binary-package.nix
@@ -0,0 +1,87 @@
+{ lib
+, writeShellApplication
+, gnused
+, jo
+, lastversion
+, nix-prefetch
+}:
+
+let
+  concatMapStringAttrsSep = sep: f: attrs:
+    lib.concatMapStringsSep sep (name: f name attrs.${name}) (lib.attrNames attrs);
+in
+lib.makeOverridable (
+{ attrPath ? null
+, filesToOverride
+, formatAttrNames
+, prefetchHashAlgo ? "sha256"
+, repoUrl
+, fetchVersionCommand ? [ "lastversion" repoUrl ]
+}@args:
+let
+  updateScriptBin = writeShellApplication {
+    name = "update-binary-package";
+    runtimeInputs = [
+      gnused
+      jo
+      lastversion
+      nix-prefetch
+    ];
+    text = ''
+      set -x
+      ${concatMapStringAttrsSep "\n" lib.toShellVar ({
+        inherit
+          formatAttrNames
+          prefetchHashAlgo
+          ;
+      })}
+      mainAttrPath="''$UPDATE_NIX_ATTR_PATH"
+      oldVersion="''${UPDATE_NIX_OLD_VERSION:-$(nix --extra-experimental-features "nix-command" eval --impure --raw --expr "(import ./. { }).$mainAttrPath.version")}"
+      newVersion="''${VERSION:-$(${if lib.isList fetchVersionCommand then lib.escapeShellArgs fetchVersionCommand else fetchVersionCommand})}"
+      filesToOverride=("$@")
+      if [[ "$oldVersion" == "$newVersion" ]]; then
+        echo "No version change detected. Both are $oldVersion." >&2
+        echo []
+        exit 0
+      fi
+      declare -a oldHashes=()
+      for format in "''${formatAttrNames[@]}"; do
+        oldHashes+=("$(nix --extra-experimental-features "nix-command" eval --impure --raw --expr "(import ./. { }).$mainAttrPath.$format.src.outputHash")")
+      done
+      for fileToOverride in "''${filesToOverride[@]}"; do
+        sed -i "s#\"$oldVersion\"#\"$newVersion\"#g" "$fileToOverride"
+      done
+      declare -a newHashes=()
+      for formatAttrName in "''${formatAttrNames[@]}"; do
+        newHashes+=("$(nix-prefetch --expr "{ $prefetchHashAlgo }: ((import ./. { }).$mainAttrPath.$formatAttrName.override { hash = $prefetchHashAlgo; }).src")")
+      done
+      declare -a sedHashCommand=()
+      for i in "''${!formatAttrNames[@]}"; do
+        sedHashCommand+=(-e "s#''${oldHashes[$i]}#''${newHashes[$i]}#g")
+      done
+      for fileToOverride in "''${filesToOverride[@]}"; do
+        sed -i "''${sedHashCommand[@]}" "$fileToOverride"
+      done
+      jo -p -a "$(jo -- \
+        -s attrPath="$mainAttrPath" \
+        -s oldVersion="$oldVersion" \
+        -s newVersion="$newVersion" \
+        files="$(jo -a "''${filesToOverride[@]}")" \
+      )"
+    '';
+  };
+in
+{
+  command = [
+    (lib.getExe updateScriptBin)
+  ] ++ filesToOverride;
+  supportedFeatures = [
+    "commit"
+  ];
+  # This is for debugging purpose.
+  # Invoke the following command to see how  how the result updateScript work in real time:
+  # UPDATE_NIX_ATTR_PATH=<attribute path> nix run .#<attribute path>.updateScript.updateScriptBin <files in need of update>
+  inherit updateScriptBin; # for debugging purpose
+} // lib.optionalAttrs (attrPath != null) {
+  inherit attrPath;
+})
