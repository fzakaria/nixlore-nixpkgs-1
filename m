From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unrar: move to pkgs/by-name
Date: Thu, 29 Feb 2024 19:26:37 +0000
Message-ID: <292396.patch.b72ee72a80dd@nixpkgs.nixlore.dev>
In-Reply-To: <292396@nixpkgs.nixlore.dev>
References: <292396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292396/commits/b72ee72a80dd4c7e93b508ab64daf9de4ab8cbb0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar/package.nix        | 61 ++++++++++++++++++++++++
 pkgs/by-name/un/unrar/setup-hook.sh      |  5 ++
 pkgs/tools/archivers/unrar/default.nix   | 61 ------------------------
 pkgs/tools/archivers/unrar/setup-hook.sh |  5 --
 pkgs/top-level/all-packages.nix          |  2 -
 5 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/un/unrar/package.nix
 create mode 100644 pkgs/by-name/un/unrar/setup-hook.sh
 delete mode 100644 pkgs/tools/archivers/unrar/default.nix
 delete mode 100644 pkgs/tools/archivers/unrar/setup-hook.sh

diff --git a/pkgs/by-name/un/unrar/package.nix b/pkgs/by-name/un/unrar/package.nix
new file mode 100644
index 000000000000..8b4f46088b2d
--- /dev/null
+++ b/pkgs/by-name/un/unrar/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unrar";
+  version = "6.2.12";
+
+  src = fetchzip {
+    url = "https://www.rarlab.com/rar/unrarsrc-${finalAttrs.version}.tar.gz";
+    stripRoot = false;
+    hash = "sha256-VAL3o9JGmkAcEssa/P/SL9nyxnigb7dX9YZBHrG9f0A=";
+  };
+
+  sourceRoot = finalAttrs.src.name;
+
+  postPatch = ''
+    substituteInPlace unrar/makefile \
+      --replace "CXX=" "#CXX=" \
+      --replace "STRIP=" "#STRIP=" \
+      --replace "AR=" "#AR="
+  '';
+
+  outputs = [ "out" "dev" ];
+
+  # `make {unrar,lib}` call `make clean` implicitly
+  # separate build into different dirs to avoid deleting them
+  buildPhase = ''
+    runHook preBuild
+
+    cp -a unrar libunrar
+    make -C libunrar lib
+    make -C unrar -j1
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 unrar/unrar -t $out/bin/
+    install -Dm644 unrar/{acknow.txt,license.txt} -t $out/share/doc/unrar/
+
+    install -Dm755 libunrar/libunrar.so -t $out/lib/
+    install -Dm644 libunrar/dll.hpp -t $dev/include/unrar/
+
+    runHook postInstall
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  meta = with lib; {
+    description = "Utility for RAR archives";
+    homepage = "https://www.rarlab.com/";
+    license = licenses.unfreeRedistributable;
+    mainProgram = "unrar";
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/by-name/un/unrar/setup-hook.sh b/pkgs/by-name/un/unrar/setup-hook.sh
new file mode 100644
index 000000000000..41d6a5cd217b
--- /dev/null
+++ b/pkgs/by-name/un/unrar/setup-hook.sh
@@ -0,0 +1,5 @@
+unpackCmdHooks+=(_tryUnrar)
+_tryUnrar() {
+    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
+    unrar x "$curSrc" >/dev/null
+}
diff --git a/pkgs/tools/archivers/unrar/default.nix b/pkgs/tools/archivers/unrar/default.nix
deleted file mode 100644
index 8b4f46088b2d..000000000000
--- a/pkgs/tools/archivers/unrar/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, stdenv
-, fetchzip
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "unrar";
-  version = "6.2.12";
-
-  src = fetchzip {
-    url = "https://www.rarlab.com/rar/unrarsrc-${finalAttrs.version}.tar.gz";
-    stripRoot = false;
-    hash = "sha256-VAL3o9JGmkAcEssa/P/SL9nyxnigb7dX9YZBHrG9f0A=";
-  };
-
-  sourceRoot = finalAttrs.src.name;
-
-  postPatch = ''
-    substituteInPlace unrar/makefile \
-      --replace "CXX=" "#CXX=" \
-      --replace "STRIP=" "#STRIP=" \
-      --replace "AR=" "#AR="
-  '';
-
-  outputs = [ "out" "dev" ];
-
-  # `make {unrar,lib}` call `make clean` implicitly
-  # separate build into different dirs to avoid deleting them
-  buildPhase = ''
-    runHook preBuild
-
-    cp -a unrar libunrar
-    make -C libunrar lib
-    make -C unrar -j1
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 unrar/unrar -t $out/bin/
-    install -Dm644 unrar/{acknow.txt,license.txt} -t $out/share/doc/unrar/
-
-    install -Dm755 libunrar/libunrar.so -t $out/lib/
-    install -Dm644 libunrar/dll.hpp -t $dev/include/unrar/
-
-    runHook postInstall
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with lib; {
-    description = "Utility for RAR archives";
-    homepage = "https://www.rarlab.com/";
-    license = licenses.unfreeRedistributable;
-    mainProgram = "unrar";
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/tools/archivers/unrar/setup-hook.sh b/pkgs/tools/archivers/unrar/setup-hook.sh
deleted file mode 100644
index 41d6a5cd217b..000000000000
--- a/pkgs/tools/archivers/unrar/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-unpackCmdHooks+=(_tryUnrar)
-_tryUnrar() {
-    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
-    unrar x "$curSrc" >/dev/null
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f95cc9b1f393..18d2056f9bd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14660,8 +14660,6 @@ with pkgs;
 
   unnaturalscrollwheels = callPackage ../tools/inputmethods/unnaturalscrollwheels { };
 
-  unrar = callPackage ../tools/archivers/unrar { };
-
   unrar-wrapper = python3Packages.callPackage ../tools/archivers/unrar-wrapper { };
 
   uptime-kuma = callPackage ../servers/monitoring/uptime-kuma { };
