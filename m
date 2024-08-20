From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] windowmaker.dockapps.wmCalClock: init
Date: Tue, 20 Aug 2024 01:10:56 +0000
Message-ID: <335961.patch.60da603c5299@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/60da603c52999b4ceaee4b387fcdd0bb6d63aa34
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dockapps/wmCalClock/package.nix           | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmCalClock/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock/package.nix
new file mode 100644
index 000000000000..87a8124bcaee
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  installShellFiles,
+  libX11,
+  libXext,
+  libXpm,
+  stdenv,
+  windowmaker,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wmCalClock";
+  inherit (windowmaker.dockapps.dockapps-sources) version;
+
+  src = windowmaker.dockapps.dockapps-sources;
+
+  sourceRoot = "${finalAttrs.src.name}/wmCalClock/Src";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [
+    libX11
+    libXext
+    libXpm
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  installFlags = [ "DESTDIR=${placeholder "out"}" ];
+
+  # TODO: convert to __structuredAttrs
+  preBuild = ''
+    makeFlagsArray+=(
+      CC="${stdenv.cc.targetPrefix}cc"
+      INCDIR="-I${libX11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
+      LIBDIR="-I${libX11}/lib -I${libXext}/lib -I${libXpm}/lib"
+    )
+  '';
+
+  # install target from Makefile is not good...
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 wmCalClock -t ${placeholder "out"}/bin
+    installManPage wmCalClock.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.dockapps.net/wmcalclock";
+    description = "Calendar clock with antialiased text";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "wmCalClock";
+    inherit (windowmaker.meta) maintainers platforms;
+  };
+})
