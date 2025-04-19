From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] primusLib: move to by-name
Date: Sat, 19 Apr 2025 03:24:25 +0000
Message-ID: <399935.patch.971c590ecdd8@nixpkgs.nixlore.dev>
In-Reply-To: <399935@nixpkgs.nixlore.dev>
References: <399935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399935/commits/971c590ecdd8213928742d46cfdd25fc441b543a
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primusLib/package.nix | 69 +++++++++++++++++++++++++++
 pkgs/tools/X11/primus/lib.nix         | 68 --------------------------
 pkgs/top-level/all-packages.nix       |  4 --
 3 files changed, 69 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/pr/primusLib/package.nix
 delete mode 100644 pkgs/tools/X11/primus/lib.nix

diff --git a/pkgs/by-name/pr/primusLib/package.nix b/pkgs/by-name/pr/primusLib/package.nix
new file mode 100644
index 000000000000..dfe3c58ce1fa
--- /dev/null
+++ b/pkgs/by-name/pr/primusLib/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  libX11,
+  libGL,
+  linuxPackages,
+  nvidia_x11 ? linuxPackages.nvidia_x11.override { libsOnly = true; },
+  libglvnd,
+}:
+
+let
+  aPackage =
+    if nvidia_x11 == null then
+      libGL
+    else if nvidia_x11.useGLVND then
+      libglvnd
+    else
+      nvidia_x11;
+
+in
+stdenv.mkDerivation {
+  pname = "primus-lib";
+  version = "unstable-2015-04-28";
+
+  src = fetchFromGitHub {
+    owner = "amonakov";
+    repo = "primus";
+    rev = "d1afbf6fce2778c0751eddf19db9882e04f18bfd";
+    sha256 = "118jm57ccawskb8vjq3a9dpa2gh72nxzvx2zk7zknpy0arrdznj1";
+  };
+
+  patches = [
+    # Bump buffer size for long library paths.
+    (fetchpatch {
+      url = "https://github.com/abbradar/primus/commit/2f429e232581c556df4f4bf210aee8a0c99c60b7.patch";
+      sha256 = "1da6ynz7r7x98495i329sf821308j1rpy8prcdraqahz7p4c89nc";
+    })
+  ];
+
+  buildInputs = [
+    libX11
+    libGL
+  ];
+
+  makeFlags = [
+    "LIBDIR=$(out)/lib"
+    "PRIMUS_libGLa=${aPackage}/lib/libGL.so"
+    "PRIMUS_libGLd=${libGL}/lib/libGL.so"
+  ];
+
+  installPhase = ''
+    ln -s $out/lib/libGL.so.1 $out/lib/libGL.so
+  '';
+
+  passthru.glvnd = if nvidia_x11 != null && nvidia_x11.useGLVND then nvidia_x11 else null;
+
+  meta = {
+    description = "Low-overhead client-side GPU offloading";
+    homepage = "https://github.com/amonakov/primus";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/tools/X11/primus/lib.nix b/pkgs/tools/X11/primus/lib.nix
deleted file mode 100644
index a8f9761f2da9..000000000000
--- a/pkgs/tools/X11/primus/lib.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  libX11,
-  libGL,
-  nvidia_x11 ? null,
-  libglvnd,
-}:
-
-let
-  aPackage =
-    if nvidia_x11 == null then
-      libGL
-    else if nvidia_x11.useGLVND then
-      libglvnd
-    else
-      nvidia_x11;
-
-in
-stdenv.mkDerivation {
-  pname = "primus-lib";
-  version = "unstable-2015-04-28";
-
-  src = fetchFromGitHub {
-    owner = "amonakov";
-    repo = "primus";
-    rev = "d1afbf6fce2778c0751eddf19db9882e04f18bfd";
-    sha256 = "118jm57ccawskb8vjq3a9dpa2gh72nxzvx2zk7zknpy0arrdznj1";
-  };
-
-  patches = [
-    # Bump buffer size for long library paths.
-    (fetchpatch {
-      url = "https://github.com/abbradar/primus/commit/2f429e232581c556df4f4bf210aee8a0c99c60b7.patch";
-      sha256 = "1da6ynz7r7x98495i329sf821308j1rpy8prcdraqahz7p4c89nc";
-    })
-  ];
-
-  buildInputs = [
-    libX11
-    libGL
-  ];
-
-  makeFlags = [
-    "LIBDIR=$(out)/lib"
-    "PRIMUS_libGLa=${aPackage}/lib/libGL.so"
-    "PRIMUS_libGLd=${libGL}/lib/libGL.so"
-  ];
-
-  installPhase = ''
-    ln -s $out/lib/libGL.so.1 $out/lib/libGL.so
-  '';
-
-  passthru.glvnd = if nvidia_x11 != null && nvidia_x11.useGLVND then nvidia_x11 else null;
-
-  meta = {
-    description = "Low-overhead client-side GPU offloading";
-    homepage = "https://github.com/amonakov/primus";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc0e13af2e01..46ddd84a8ea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16545,10 +16545,6 @@ with pkgs;
       if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.virtualglLib else null;
   };
 
-  primusLib = callPackage ../tools/X11/primus/lib.nix {
-    nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
-  };
-
   primus = callPackage ../tools/X11/primus {
     stdenv_i686 = pkgsi686Linux.stdenv;
     primusLib_i686 =
