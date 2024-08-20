From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] windowmaker.dockapps.wmcube: init
Date: Tue, 20 Aug 2024 01:10:57 +0000
Message-ID: <335961.patch.c7626b67c15f@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/c7626b67c15fed0056038248107dcd248ba0ebf3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../windowmaker/dockapps/wmcube/package.nix   | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmcube/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmcube/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmcube/package.nix
new file mode 100644
index 000000000000..7196a4c70a11
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmcube/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  libX11,
+  libXext,
+  libXpm,
+  stdenv,
+  windowmaker,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wmcube";
+  inherit (windowmaker.dockapps.dockapps-sources) version;
+
+  src = windowmaker.dockapps.dockapps-sources;
+
+  sourceRoot = "${finalAttrs.src.name}/wmcube/wmcube";
+
+  buildInputs = [
+    libX11
+    libXext
+    libXpm
+    windowmaker.dockapps.libdockapp
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
+  postPatch = ''
+    substituteInPlace wmcube.c \
+      --replace-fail "/usr/share/wmcube/" "$out/share/wmcube/"
+  '';
+
+  preBuild = ''
+    makeFlagsArray+=(
+      CC="${stdenv.cc.targetPrefix}cc"
+      PREFIX="${placeholder "out"}"
+      BINDIR=''${!outputBin}/bin
+      MANDIR=''${!outputMan}/share/man/man1
+      DOCDIR=''${!outputDoc}/share/doc/wmcube-${finalAttrs.version}
+      VERSION="${finalAttrs.version}"
+      LIBDIR="-L${lib.getLib libX11}/lib -L${lib.getLib libXext}/lib \
+    -L${lib.getLib libXpm}/lib -L${lib.getLib windowmaker.dockapps.libdockapp}/lib"
+      INCDIR="-I${lib.getDev libX11}/lib -I${lib.getDev libXext}/lib \
+    -I${lib.getDev libXpm}/lib -I${lib.getDev windowmaker.dockapps.libdockapp}/lib"
+      LIBS="-lm -lXpm -lXext -lX11 -ldockapp"
+    )
+  '';
+
+  preInstall = ''
+    mkdir -pv ''${!outputBin}/bin \
+              ''${!outputMan}/share/man/man1 \
+              ''${!outputDoc}/share/doc/wmcube-${finalAttrs.version}
+  '';
+
+  meta = {
+    homepage = "https://www.dockapps.net/wmcube";
+    description = "Show a rotating 3D object";
+    longDescription = ''
+      wmcube is a dockapp displaying a realtime rotating 3D object (plugin)
+      together with the current CPU load.  The speed of the rotation depends on
+      the CPU load.
+    '';
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "wmcube";
+    inherit (windowmaker.meta) maintainers platforms;
+  };
+})
