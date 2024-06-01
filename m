From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] briar-desktop: 0.6.0 -> 0.6.1
Date: Sat, 01 Jun 2024 09:03:04 +0000
Message-ID: <316361.patch.82362f686f19@nixpkgs.nixlore.dev>
In-Reply-To: <316361@nixpkgs.nixlore.dev>
References: <316361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316361/commits/82362f686f19b0b97666c7fea36f4a6f3fcffeec
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../briar-desktop/default.nix                 | 64 -------------------
 pkgs/by-name/br/briar-desktop/package.nix     | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
 create mode 100644 pkgs/by-name/br/briar-desktop/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix b/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
deleted file mode 100644
index 9ce9801ae2ed..000000000000
--- a/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, openjdk
-, libnotify
-, makeWrapper
-, tor
-, p7zip
-, bash
-, writeScript
-}:
-let
-
-  briar-tor = writeScript "briar-tor" ''
-    #! ${bash}/bin/bash
-    exec ${tor}/bin/tor "$@"
-  '';
-
-in
-stdenv.mkDerivation rec {
-  pname = "briar-desktop";
-  version = "0.6.0-beta";
-
-  src = fetchurl {
-    url = "https://desktop.briarproject.org/jars/linux/${version}/briar-desktop-linux-${version}.jar";
-    hash = "sha256-ITlg2THQwP91nVxHhLfXPBtC4e3EU9V7D/15XqWC7FE=";
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    p7zip
-  ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib}
-    cp ${src} $out/lib/briar-desktop.jar
-    makeWrapper ${openjdk}/bin/java $out/bin/briar-desktop \
-      --add-flags "-jar $out/lib/briar-desktop.jar" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
-        libnotify
-      ]}"
-  '';
-
-  fixupPhase = ''
-    # Replace the embedded Tor binary (which is in a Tar archive)
-    # with one from Nixpkgs.
-    cp ${briar-tor} ./tor
-    for arch in {aarch64,armhf,x86_64}; do
-      7z a tor_linux-$arch.zip tor
-      7z a $out/lib/briar-desktop.jar tor_linux-$arch.zip
-    done
-  '';
-
-  meta = with lib; {
-    description = "Decentalized and secure messnger";
-    mainProgram = "briar-desktop";
-    homepage = "https://code.briarproject.org/briar/briar-desktop";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ onny ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
new file mode 100644
index 000000000000..5bb220d32246
--- /dev/null
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchurl
+, openjdk
+, libnotify
+, makeWrapper
+, tor
+, p7zip
+, bash
+, writeScript
+}:
+let
+
+  briar-tor = writeScript "briar-tor" ''
+    #! ${bash}/bin/bash
+    exec ${tor}/bin/tor "$@"
+  '';
+
+in
+stdenv.mkDerivation rec {
+  pname = "briar-desktop";
+  version = "0.6.1-beta";
+
+  src = fetchurl {
+    url = "https://desktop.briarproject.org/jars/linux/${version}/briar-desktop-linux-${version}.jar";
+    hash = "sha256-Np5yf9z+jtmQ8x0OgB7y6mpR/Rdb6ogd17fFRY7h/bM=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    p7zip
+  ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib}
+    cp ${src} $out/lib/briar-desktop.jar
+    makeWrapper ${openjdk}/bin/java $out/bin/briar-desktop \
+      --add-flags "-jar $out/lib/briar-desktop.jar" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
+        libnotify
+      ]}"
+  '';
+
+  fixupPhase = ''
+    # Replace the embedded Tor binary (which is in a Tar archive)
+    # with one from Nixpkgs.
+    cp ${briar-tor} ./tor
+    for arch in {aarch64,armhf,x86_64}; do
+      7z a tor_linux-$arch.zip tor
+      7z a $out/lib/briar-desktop.jar tor_linux-$arch.zip
+    done
+  '';
+
+  meta = with lib; {
+    description = "Decentalized and secure messnger";
+    mainProgram = "briar-desktop";
+    homepage = "https://code.briarproject.org/briar/briar-desktop";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ onny ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d22bedd72eeb..f5c8a3dcdb13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6463,8 +6463,6 @@ with pkgs;
 
   boofuzz= callPackage ../tools/security/boofuzz { };
 
-  briar-desktop = callPackage ../applications/networking/instant-messengers/briar-desktop { };
-
   bsdbuild = callPackage ../development/tools/misc/bsdbuild { };
 
   bsdiff = callPackage ../tools/compression/bsdiff { };
