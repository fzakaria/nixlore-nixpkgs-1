From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] windowmaker.dockapps.libdockapp: init
Date: Tue, 20 Aug 2024 01:10:53 +0000
Message-ID: <335961.patch.587452ad4d7c@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/587452ad4d7c16fdad36d4d50d7ab9bf80894384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dockapps/libdockapp/package.nix           | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/libdockapp/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp/package.nix
new file mode 100644
index 000000000000..b449d2bf4354
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  autoreconfHook,
+  fontutil,
+  libX11,
+  libXext,
+  libXpm,
+  mkfontdir,
+  pkg-config,
+  stdenv,
+  windowmaker,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdockapp";
+  inherit (finalAttrs.src) version;
+
+  src = windowmaker.dockapps.dockapps-sources;
+
+  sourceRoot = "${finalAttrs.src.name}/libdockapp";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    fontutil
+    mkfontdir
+    pkg-config
+  ];
+
+  buildInputs = [
+    libX11
+    libXext
+    libXpm
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  configureFlags = [
+    (lib.withFeature false "examples")
+    # There is a bug on --with-font
+    (lib.withFeature false "font")
+  ];
+
+  meta = {
+    description = "Library providing a framework for dockapps";
+    homepage = "https://www.dockapps.net/libdockapp";
+    license = lib.licenses.gpl2Plus;
+    inherit (windowmaker.meta) maintainers platforms;
+  };
+})
