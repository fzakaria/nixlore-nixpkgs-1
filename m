From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odiff: init at 3.2.0
Date: Mon, 25 Nov 2024 08:16:03 +0000
Message-ID: <358915.patch.12cb65f7576f@nixpkgs.nixlore.dev>
In-Reply-To: <358915@nixpkgs.nixlore.dev>
References: <358915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358915/commits/12cb65f7576fa104fba43214cee0a3b529ff7a85
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odiff/package.nix             | 40 +++++++++++++++++++
 pkgs/development/ocaml-modules/odiff/core.nix | 24 +++++++++++
 pkgs/development/ocaml-modules/odiff/io.nix   | 28 +++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 4 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/od/odiff/package.nix
 create mode 100644 pkgs/development/ocaml-modules/odiff/core.nix
 create mode 100644 pkgs/development/ocaml-modules/odiff/io.nix

diff --git a/pkgs/by-name/od/odiff/package.nix b/pkgs/by-name/od/odiff/package.nix
new file mode 100644
index 000000000000..28ce68e6140b
--- /dev/null
+++ b/pkgs/by-name/od/odiff/package.nix
@@ -0,0 +1,40 @@
+{ ocamlPackages }:
+
+let
+  inherit (ocamlPackages)
+    buildDunePackage
+    cmdliner
+    dune-build-info
+    odiff-core
+    odiff-io
+    alcotest
+    ;
+in
+buildDunePackage {
+  pname = "odiff";
+  inherit (odiff-core) version src;
+
+  buildInputs = [
+    cmdliner
+    dune-build-info
+    odiff-core
+    odiff-io
+  ];
+
+  doCheck = true;
+
+  checkInputs = [ alcotest ];
+
+  preCheck = ''
+    mkdir -p _build/default/test
+    cp -r test/test-images _build/default/test/test-images
+  '';
+
+  postInstall = ''
+    mv $out/bin/ODiffBin $out/bin/odiff
+  '';
+
+  meta = odiff-core.meta // {
+    mainProgram = "odiff";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/odiff/core.nix b/pkgs/development/ocaml-modules/odiff/core.nix
new file mode 100644
index 000000000000..cdbaf6b7fcdb
--- /dev/null
+++ b/pkgs/development/ocaml-modules/odiff/core.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+}:
+
+buildDunePackage rec {
+  pname = "odiff-core";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "dmtrKovalenko";
+    repo = "odiff";
+    tag = "v${version}";
+    hash = "sha256-WCl0Ze2KglFvycr0sx8H/cHKb/Fx1cfDY/VKii7kK1I=";
+  };
+
+  meta = {
+    homepage = "https://github.com/dmtrKovalenko/odiff";
+    description = "The fastest pixel-by-pixel image visual difference tool in the world";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kalekseev ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/odiff/io.nix b/pkgs/development/ocaml-modules/odiff/io.nix
new file mode 100644
index 000000000000..4a6f46149186
--- /dev/null
+++ b/pkgs/development/ocaml-modules/odiff/io.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildDunePackage,
+  odiff-core,
+  dune-configurator,
+  libspng,
+  libjpeg,
+  libtiff,
+}:
+
+buildDunePackage {
+  pname = "odiff-io";
+  inherit (odiff-core) version src meta;
+
+  buildInputs = [
+    dune-configurator
+    odiff-core
+  ];
+
+  preBuild = ''
+    export LIBJPEG_CFLAGS="-I${lib.getDev libjpeg}/include"
+    export LIBJPEG_LIBS="-L${lib.getLib libjpeg}/lib -ljpeg"
+    export LIBPNG_CFLAGS="-I${lib.getDev libspng}/include"
+    export LIBPNG_LIBS="-L${lib.getLib libspng}/lib -lspng"
+    export LIBTIFF_CFLAGS="-I${lib.getDev libtiff}/include"
+    export LIBTIFF_LIBS="-L${lib.getLib libtiff}/lib -ltiff"
+  '';
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 19d7a829fc29..28fc5fc0c3ae 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1429,6 +1429,10 @@ let
 
     odds = callPackage ../development/ocaml-modules/odds { };
 
+    odiff-core = callPackage ../development/ocaml-modules/odiff/core.nix { };
+
+    odiff-io = callPackage ../development/ocaml-modules/odiff/io.nix { };
+
     odig = callPackage ../development/ocaml-modules/odig { };
 
     odoc = callPackage ../development/ocaml-modules/odoc { };
