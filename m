From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] windowmaker.dockapps.wmsm-app: init
Date: Tue, 20 Aug 2024 01:10:58 +0000
Message-ID: <335961.patch.64b2af197bd1@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/64b2af197bd1ad0a0bd6d8baabb5f2806ecb5f70
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../windowmaker/dockapps/wmsm-app/package.nix | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmsm-app/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app/package.nix
new file mode 100644
index 000000000000..e070aee0d3ae
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app/package.nix
@@ -0,0 +1,64 @@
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
+  pname = "wmsm.app";
+  inherit (finalAttrs.src) version;
+
+  src = windowmaker.dockapps.dockapps-sources;
+
+  sourceRoot = "${finalAttrs.src.name}/wmsm.app/wmsm";
+
+  buildInputs = [
+    libX11
+    libXext
+    libXpm
+    windowmaker.dockapps.libdockapp
+  ];
+
+  strictDeps = true;
+
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "PREFIX	= /usr/X11R6/bin" "" \
+      --replace "/usr/bin/install" "install"
+  '';
+
+  preBuild = ''
+    makeFlagsArray+=(
+      CC="${stdenv.cc.targetPrefix}cc"
+      PREFIX="${placeholder "out"}"
+      LIBDIR="-L${lib.getLib libX11}/lib -L${lib.getLib libXext}/lib \
+    -L${lib.getLib libXpm}/lib -L${lib.getLib windowmaker.dockapps.libdockapp}/lib"
+      INCDIR="-I${lib.getDev libX11}/lib -I${lib.getDev libXext}/lib \
+    -I${lib.getDev libXpm}/lib -I${lib.getDev windowmaker.dockapps.libdockapp}/lib"
+      LIBS="-lm -lXpm -lXext -lX11 -ldockapp"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv ''${!outputBin}/bin/
+
+    install -Dm755 -T wmsm ''${!outputBin}/bin/wmsm
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.dockapps.net/wmsmapp";
+    description = "System monitor for Windowmaker";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "wmsm";
+    inherit (windowmaker.meta) maintainers platforms;
+  };
+})
