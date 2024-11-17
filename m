From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Support matlab binaries both in bin and bin/glnxa64
Date: Sun, 17 Nov 2024 23:12:03 +0000
Message-ID: <356831.patch.98de749edf03@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831/commits/98de749edf03b268da94d01cb497af214fbfc9e4
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/matlab/matlab.nix            | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/matlab/matlab.nix b/pkgs/applications/science/math/matlab/matlab.nix
index 380ef7b1168e..ed8d465543ca 100644
--- a/pkgs/applications/science/math/matlab/matlab.nix
+++ b/pkgs/applications/science/math/matlab/matlab.nix
@@ -19,6 +19,7 @@ stdenvNoCC.mkDerivation (self: {
   matlabBins = [
     "matlab"
     "mex"
+    "mlint"
   ];
 
   dontUnpack = true;
@@ -82,12 +83,20 @@ stdenvNoCC.mkDerivation (self: {
         launcherFor =
           name:
           writeShellScriptBin name ''
-            exec ${self.env}/bin/matlab-env ${self.unwrapped}/bin/${name} "''${@}"
+            for prefix in ${self.unwrapped}/bin ${self.unwrapped}/bin/glnxa64; do
+              exe="$prefix/${name}"
+              if [[ -f "$exe" ]]; then
+                exec ${self.env}/bin/matlab-env "$exe" "''${@}"
+              fi
+            done
+
+            echo "couldn't find MATLAB binary ${name}"
+            exit 1
           '';
       in
       lib.concatMapStringsSep "\n" (name: ''
-        if [ ! -f ${self.unwrapped}/bin/${name} ]; then
-          echo "MATLAB binary ${name} does not exist!"
+        if [ ! -f ${self.unwrapped}/bin/${name} ] && [ ! -f ${self.unwrapped}/bin/glnxa64/${name} ]; then
+          echo "couldn't find MATLAB binary ${name}"
           exit 1
         fi
         ln -sv ${lib.getExe (launcherFor name)} $out/bin/${name}
@@ -206,6 +215,16 @@ stdenvNoCC.mkDerivation (self: {
           libxcb
           ;
       };
+
+    runScript = lib.getExe (
+      writeShellScriptBin "matlab-env" ''
+        if [[ "$1" = "" ]]; then
+          exec "$SHELL"
+        else
+          exec "''${@}"
+        fi
+      ''
+    );
   };
 
   passthru.unwrapped = self.unwrapped;
