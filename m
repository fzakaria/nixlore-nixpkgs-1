From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: 24.9.2 -> 25.1.1
Date: Sat, 15 Feb 2025 17:51:10 +0000
Message-ID: <382370.patch.33e3f9d455e0@nixpkgs.nixlore.dev>
In-Reply-To: <382370@nixpkgs.nixlore.dev>
References: <382370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382370/commits/33e3f9d455e09fef0cb0c38c186765d6823af17e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conda/package.nix | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 9fbfa31b90ca..77dd1020902a 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -36,32 +36,32 @@
 # the installPath using the installer:
 # $ nix-env -iA conda
 # $ conda-shell
-# $ conda-install
+# $ install-conda
 #
 # Under normal usage, simply call `conda-shell` to activate the FHS env,
 # and then use conda commands as normal:
 # $ conda-shell
 # $ conda install spyder
 let
-  version = "24.9.2";
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system}
-      or (throw "conda: ${stdenv.hostPlatform.system} is not supported");
+  version = "25.1.1";
+
   src =
     let
+      selectSystem =
+        attrs:
+        attrs.${stdenv.hostPlatform.system}
+          or (throw "conda: ${stdenv.hostPlatform.system} is not supported");
       arch = selectSystem {
         x86_64-linux = "x86_64";
         aarch64-linux = "aarch64";
       };
-      hash = selectSystem {
-        x86_64-linux = "sha256-jZNrpgAwDgjso9h03uiMYcbzkwNZeytmuu5Ur097QSI=";
-        aarch64-linux = "sha256-hrjfdIFkbPh+d4c+l4mtt1abWCSNOqYp6y2jXm8uLu0=";
-      };
     in
     fetchurl {
       url = "https://repo.anaconda.com/miniconda/Miniconda3-py312_${version}-0-Linux-${arch}.sh";
-      inherit hash;
+      hash = selectSystem {
+        x86_64-linux = "sha256-gy3ielo1t5Y/DYNGarraPrE45RmFJV8ZDg3DUEJ6ndE=";
+        aarch64-linux = "sha256-rp0+qD35fnj9UcRS0Lx1AFoo1QTCLbbxAAgiKT+Ra1Q=";
+      };
     };
 
   conda = (
@@ -70,7 +70,7 @@ let
         zlib # libz.so.1
       ];
     in
-    runCommand "conda-install"
+    runCommand "install-conda"
       {
         nativeBuildInputs = [ makeWrapper ];
         buildInputs = [ zlib ];
@@ -89,16 +89,18 @@ let
 
         makeWrapper                            \
           $out/bin/miniconda-installer.sh      \
-          $out/bin/conda-install               \
+          $out/bin/install-conda               \
           --add-flags "-p ${installationPath}" \
           --add-flags "-b"                     \
           --prefix "LD_LIBRARY_PATH" : "${libPath}"
       ''
   );
 in
+
 buildFHSEnv {
   pname = "conda-shell";
   inherit version;
+
   targetPkgs =
     pkgs:
     (builtins.concatLists [
@@ -106,6 +108,7 @@ buildFHSEnv {
       condaDeps
       extraPkgs
     ]);
+
   profile = ''
     # Add conda to PATH
     export PATH=${installationPath}/bin:$PATH
@@ -119,7 +122,7 @@ buildFHSEnv {
     # Allows `conda activate` to work properly
     condaSh=${installationPath}/etc/profile.d/conda.sh
     if [ ! -f $condaSh ]; then
-      conda-install
+      install-conda
     fi
     source $condaSh
   '';
