From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnetpp: init at 6.0.2
Date: Mon, 30 Oct 2023 21:47:12 +0000
Message-ID: <264458.patch.f78243217c2b@nixpkgs.nixlore.dev>
In-Reply-To: <264458@nixpkgs.nixlore.dev>
References: <264458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264458/commits/f78243217c2b00549f5acfad955fde790f52031a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnetpp/package.nix | 87 +++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/om/omnetpp/package.nix

diff --git a/pkgs/by-name/om/omnetpp/package.nix b/pkgs/by-name/om/omnetpp/package.nix
new file mode 100644
index 000000000000..c60d76595847
--- /dev/null
+++ b/pkgs/by-name/om/omnetpp/package.nix
@@ -0,0 +1,87 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, bison
+, flex
+, perl
+, python3
+, libsForQt5
+, libxml2
+, zlib
+, webkitgtk
+, gnumake
+, openscenegraph
+}:
+
+let
+  python3-with-packages = python3.withPackages (ps: with ps; [ numpy pandas matplotlib scipy seaborn posix_ipc ]);
+in
+stdenv.mkDerivation rec {
+  pname = "OMNeT++";
+  version = "6.0.2";
+
+  src = fetchFromGitHub {
+    owner = "omnetpp";
+    repo = "omnetpp";
+    rev = "omnetpp-${version}";
+    hash = "sha256-hxjPYu9W+KlJuttCWS7ooxCMIP2CIKZP4+crt47Yhz4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gnumake
+    pkg-config
+    bison
+    flex
+    perl
+    python3-with-packages
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libxml2
+    zlib
+    webkitgtk
+    openscenegraph
+  ];
+
+  postPatch = ''
+    cp configure.user.dist configure.user
+    source setenv
+    patchShebangs --build src/utils/*
+  '';
+
+  makeFlags = [ "MODE=release" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+
+    mv lib/* $out/lib/
+
+    cp ${src}/setenv $out/
+    mv bin/* $out/bin/
+    chmod +x $out/setenv
+    cp configure.user Makefile.inc ${src}/Version $out/
+    cp -r ${src}/include $out/
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://omnetpp.org/";
+    description = "Extensible, modular, component-based C++ simulation library and framework, primarily for building network simulators";
+    changelog = "https://github.com/omnetpp/omnetpp/blob/master/WHATSNEW.md";
+    license = lib.licenses.unfree; # technically, the "Academic Public License"
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "omnetpp";
+    platforms = lib.platforms.linux;
+  };
+}
