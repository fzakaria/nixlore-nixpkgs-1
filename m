From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: fix aarch64-linux
Date: Mon, 09 Dec 2024 16:01:30 +0000
Message-ID: <363620.patch.b766f4430579@nixpkgs.nixlore.dev>
In-Reply-To: <363620@nixpkgs.nixlore.dev>
References: <363620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363620/commits/b766f4430579ea24f8e8383d19b2378dd1e14cae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conda/package.nix | 37 +++++++++++++++++++++++--------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 00b55b26ab5c..9fbfa31b90ca 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -44,10 +44,26 @@
 # $ conda install spyder
 let
   version = "24.9.2";
-  src = fetchurl {
-    url = "https://repo.anaconda.com/miniconda/Miniconda3-py312_${version}-0-Linux-x86_64.sh";
-    hash = "sha256-jZNrpgAwDgjso9h03uiMYcbzkwNZeytmuu5Ur097QSI=";
-  };
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system}
+      or (throw "conda: ${stdenv.hostPlatform.system} is not supported");
+  src =
+    let
+      arch = selectSystem {
+        x86_64-linux = "x86_64";
+        aarch64-linux = "aarch64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-jZNrpgAwDgjso9h03uiMYcbzkwNZeytmuu5Ur097QSI=";
+        aarch64-linux = "sha256-hrjfdIFkbPh+d4c+l4mtt1abWCSNOqYp6y2jXm8uLu0=";
+      };
+    in
+    fetchurl {
+      url = "https://repo.anaconda.com/miniconda/Miniconda3-py312_${version}-0-Linux-${arch}.sh";
+      inherit hash;
+    };
+
   conda = (
     let
       libPath = lib.makeLibraryPath [
@@ -99,7 +115,7 @@ buildFHSEnv {
     # Some other required environment variables
     export FONTCONFIG_FILE=/etc/fonts/fonts.conf
     export QTCOMPOSE=${xorg.libX11}/share/X11/locale
-    export LIBARCHIVE=${libarchive.lib}/lib/libarchive.so
+    export LIBARCHIVE=${lib.getLib libarchive}/lib/libarchive.so
     # Allows `conda activate` to work properly
     condaSh=${installationPath}/etc/profile.d/conda.sh
     if [ ! -f $condaSh ]; then
@@ -111,11 +127,14 @@ buildFHSEnv {
   runScript = "bash -l";
 
   meta = {
-    description = "Conda is a package manager for Python";
+    description = "Package manager for Python";
     mainProgram = "conda-shell";
-    homepage = "https://conda.io/";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.bsd3;
+    homepage = "https://conda.io";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    license = with lib.licenses; [ bsd3 ];
     maintainers = with lib.maintainers; [ jluttine ];
   };
 }
