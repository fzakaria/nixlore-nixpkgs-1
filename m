From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] urbit: move to by-name
Date: Tue, 28 Jan 2025 12:11:47 +0000
Message-ID: <377542.patch.81794a2efd68@nixpkgs.nixlore.dev>
In-Reply-To: <377542@nixpkgs.nixlore.dev>
References: <377542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377542/commits/81794a2efd68c014cf276451e562e22ac5e16ef3
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urbit/package.nix   | 48 +++++++++++++++++++++++++++++
 pkgs/by-name/ur/urbit/update-bin.sh | 40 ++++++++++++++++++++++++
 pkgs/misc/urbit/default.nix         | 48 -----------------------------
 pkgs/misc/urbit/update-bin.sh       | 40 ------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 5 files changed, 88 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ur/urbit/package.nix
 create mode 100755 pkgs/by-name/ur/urbit/update-bin.sh
 delete mode 100644 pkgs/misc/urbit/default.nix
 delete mode 100755 pkgs/misc/urbit/update-bin.sh

diff --git a/pkgs/by-name/ur/urbit/package.nix b/pkgs/by-name/ur/urbit/package.nix
new file mode 100644
index 000000000000..e0758ddba61c
--- /dev/null
+++ b/pkgs/by-name/ur/urbit/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+}:
+
+let
+  os = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
+  arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x86_64";
+  platform = "${os}-${arch}";
+in
+stdenv.mkDerivation rec {
+  pname = "urbit";
+  version = "3.1";
+
+  src = fetchzip {
+    url = "https://github.com/urbit/vere/releases/download/vere-v${version}/${platform}.tgz";
+    sha256 =
+      {
+        x86_64-linux = "sha256-51Zgv9QANQVMk/dc7/heYmCNfeu4k7mrYNke1/oz/94=";
+        aarch64-linux = "sha256-Tdn/ve9iCjsY/b39TZ7ErHV14mIAHdtmycgUPIzRihQ=";
+        x86_64-darwin = "sha256-y/FQIVcEn6dLWXPztC34+7+5eDMO7Xcx25D2+0p7Mxk=";
+        aarch64-darwin = "sha256-YJGRZlpTdm1x4P+GnZiKC1411tcEX+Jdnm+iyxUlsU0=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+  };
+
+  postInstall = ''
+    install -m755 -D vere-v${version}-${platform} $out/bin/urbit
+  '';
+
+  passthru.updateScript = ./update-bin.sh;
+
+  meta = with lib; {
+    homepage = "https://urbit.org";
+    description = "Operating function";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = [ maintainers.matthew-levan ];
+    license = licenses.mit;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    mainProgram = "urbit";
+  };
+}
diff --git a/pkgs/by-name/ur/urbit/update-bin.sh b/pkgs/by-name/ur/urbit/update-bin.sh
new file mode 100755
index 000000000000..b7ee514e10a7
--- /dev/null
+++ b/pkgs/by-name/ur/urbit/update-bin.sh
@@ -0,0 +1,40 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts nix-prefetch
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/default.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find urbit in $ROOT"
+  exit 1
+fi
+
+fetch_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://github.com/urbit/vere/releases/download/vere-v${VER}/${ARCH}.tgz";
+  nix-prefetch "{ stdenv, fetchzip }:
+stdenv.mkDerivation rec {
+  pname = \"vere\"; version = \"${VER}\";
+  src = fetchzip { url = \"$URL\"; };
+}
+"
+}
+
+replace_sha() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+VERE_VER=$(curl https://bootstrap.urbit.org/vere/live/last)
+
+VERE_LINUX_AARCH64_SHA256=$(fetch_arch "$VERE_VER" "linux-aarch64")
+VERE_LINUX_X64_SHA256=$(fetch_arch "$VERE_VER" "linux-x86_64")
+VERE_DARWIN_AARCH64_SHA256=$(fetch_arch "$VERE_VER" "macos-aarch64")
+VERE_DARWIN_X64_SHA256=$(fetch_arch "$VERE_VER" "macos-x86_64")
+
+sed -i "s/version = \".*\"/version = \"$VERE_VER\"/" "$NIX_DRV"
+
+replace_sha "aarch64-linux" "$VERE_LINUX_AARCH64_SHA256"
+replace_sha "x86_64-linux" "$VERE_LINUX_X64_SHA256"
+replace_sha "aarch64-darwin" "$VERE_DARWIN_AARCH64_SHA256"
+replace_sha "x86_64-darwin" "$VERE_DARWIN_X64_SHA256"
diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
deleted file mode 100644
index e0758ddba61c..000000000000
--- a/pkgs/misc/urbit/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-}:
-
-let
-  os = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
-  arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x86_64";
-  platform = "${os}-${arch}";
-in
-stdenv.mkDerivation rec {
-  pname = "urbit";
-  version = "3.1";
-
-  src = fetchzip {
-    url = "https://github.com/urbit/vere/releases/download/vere-v${version}/${platform}.tgz";
-    sha256 =
-      {
-        x86_64-linux = "sha256-51Zgv9QANQVMk/dc7/heYmCNfeu4k7mrYNke1/oz/94=";
-        aarch64-linux = "sha256-Tdn/ve9iCjsY/b39TZ7ErHV14mIAHdtmycgUPIzRihQ=";
-        x86_64-darwin = "sha256-y/FQIVcEn6dLWXPztC34+7+5eDMO7Xcx25D2+0p7Mxk=";
-        aarch64-darwin = "sha256-YJGRZlpTdm1x4P+GnZiKC1411tcEX+Jdnm+iyxUlsU0=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-  };
-
-  postInstall = ''
-    install -m755 -D vere-v${version}-${platform} $out/bin/urbit
-  '';
-
-  passthru.updateScript = ./update-bin.sh;
-
-  meta = with lib; {
-    homepage = "https://urbit.org";
-    description = "Operating function";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-    maintainers = [ maintainers.matthew-levan ];
-    license = licenses.mit;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    mainProgram = "urbit";
-  };
-}
diff --git a/pkgs/misc/urbit/update-bin.sh b/pkgs/misc/urbit/update-bin.sh
deleted file mode 100755
index b7ee514e10a7..000000000000
--- a/pkgs/misc/urbit/update-bin.sh
+++ /dev/null
@@ -1,40 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts nix-prefetch
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/default.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find urbit in $ROOT"
-  exit 1
-fi
-
-fetch_arch() {
-  VER="$1"; ARCH="$2"
-  URL="https://github.com/urbit/vere/releases/download/vere-v${VER}/${ARCH}.tgz";
-  nix-prefetch "{ stdenv, fetchzip }:
-stdenv.mkDerivation rec {
-  pname = \"vere\"; version = \"${VER}\";
-  src = fetchzip { url = \"$URL\"; };
-}
-"
-}
-
-replace_sha() {
-  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
-}
-
-VERE_VER=$(curl https://bootstrap.urbit.org/vere/live/last)
-
-VERE_LINUX_AARCH64_SHA256=$(fetch_arch "$VERE_VER" "linux-aarch64")
-VERE_LINUX_X64_SHA256=$(fetch_arch "$VERE_VER" "linux-x86_64")
-VERE_DARWIN_AARCH64_SHA256=$(fetch_arch "$VERE_VER" "macos-aarch64")
-VERE_DARWIN_X64_SHA256=$(fetch_arch "$VERE_VER" "macos-x86_64")
-
-sed -i "s/version = \".*\"/version = \"$VERE_VER\"/" "$NIX_DRV"
-
-replace_sha "aarch64-linux" "$VERE_LINUX_AARCH64_SHA256"
-replace_sha "x86_64-linux" "$VERE_LINUX_X64_SHA256"
-replace_sha "aarch64-darwin" "$VERE_DARWIN_AARCH64_SHA256"
-replace_sha "x86_64-darwin" "$VERE_DARWIN_X64_SHA256"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b937bd1207a..26e2ed6b7fe7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17991,8 +17991,6 @@ with pkgs;
 
   unityhub = callPackage ../development/tools/unityhub { };
 
-  urbit = callPackage ../misc/urbit { };
-
   unixcw = libsForQt5.callPackage ../applications/radio/unixcw { };
 
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
