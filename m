From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grenedalf: init at 0.6.2
Date: Thu, 19 Dec 2024 19:48:31 +0000
Message-ID: <366618.patch.261feca650f1@nixpkgs.nixlore.dev>
In-Reply-To: <366618@nixpkgs.nixlore.dev>
References: <366618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366618/commits/261feca650f1cd65d1a12f395e0e16fb740688f1
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grenedalf/package.nix | 85 +++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/gr/grenedalf/package.nix

diff --git a/pkgs/by-name/gr/grenedalf/package.nix b/pkgs/by-name/gr/grenedalf/package.nix
new file mode 100644
index 000000000000..5d2e8a85a8a9
--- /dev/null
+++ b/pkgs/by-name/gr/grenedalf/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  autoconf,
+  pkg-config,
+  libz,
+  bzip2,
+  xz,
+  libdeflate,
+  htslib,
+  fetchurl,
+}:
+
+let
+  # Grenedalf is binded to htslib 1.16 and does not link with libcurl
+  htslib_gr = htslib.overrideDerivation (oldAttrs: rec {
+    version = "1.16";
+    name = "${oldAttrs.pname}-nocurl-${version}";
+    src = fetchurl {
+      url = "https://github.com/samtools/htslib/releases/download/${version}/htslib-${version}.tar.bz2";
+      sha256 = "sha256-YGt8ev9zc0zwM+zRVvQFKfpXkvVFJJUqKJOMoIkNeSQ=";
+    };
+    configureFlags = [
+      "--disable-libcurl"
+      "--disable-plugins"
+    ];
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "grenedalf";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "lczech";
+    repo = "grenedalf";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DJ7nZjOvYFQlN/L+S2QcMVvH/M9Dhla4VXl2nxc22m4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    autoconf
+  ];
+
+  buildInputs = [
+    libz
+    bzip2
+    xz
+    libdeflate
+    htslib_gr
+  ];
+
+  cmakeFlags = [
+    "-DHTSLIB_DIR=${htslib_gr}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ../bin/grenedalf $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/lczech/grenedalf";
+    description = "Collection of commands for working with population genetic data";
+    longDescription = ''
+      grenedalf is a collection of commands for working with population genetic
+      data, in particular from pool sequencing. Its main focus are statistical
+      analyses such as Tajima's D and Fst. The statistics follow the approaches
+      of PoPoolation and PoPoolation2, as well as poolfstat and npstat. However,
+      compared to those, grenedalf is significantly more scalable, more user
+      friendly, and offers more settings and input file formats.
+    '';
+    platforms = platforms.all;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bzizou ];
+  };
+})
