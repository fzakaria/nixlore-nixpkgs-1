From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gvmd: init at 23.4.0
Date: Sat, 13 Apr 2024 02:14:41 +0000
Message-ID: <303758.patch.c3b29136d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <303758@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758/commits/c3b29136d2ff2d3d63528721ef3df4a0aab3d750
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/greenbone/gvmd/releases/tag/v23.4.0
---
 pkgs/by-name/gv/gvmd/package.nix | 136 +++++++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/gv/gvmd/package.nix

diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
new file mode 100644
index 000000000000..22c101624a54
--- /dev/null
+++ b/pkgs/by-name/gv/gvmd/package.nix
@@ -0,0 +1,136 @@
+{
+  cmake,
+  doxygen,
+  fetchFromGitHub,
+  git,
+  glib,
+  gnutls,
+  gpgme,
+  graphviz,
+  gvm-libs,
+  icu,
+  lib,
+  libbsd,
+  libical,
+  libidn2,
+  libpkgconf,
+  libselinux,
+  libsepol,
+  libtasn1,
+  libxslt,
+  openvas-scanner,
+  ospd-openvas,
+  p11-kit,
+  perl538Packages,
+  pcre2,
+  pkg-config,
+  postgresql,
+  stdenv,
+  util-linux,
+  xmltoman,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gvmd";
+  version = "23.4.0";
+
+  src = fetchFromGitHub {
+    owner = "greenbone";
+    repo = "gvmd";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Bxq6o98viMMwt2eoiZgPDTYqD/z6jRWYLgH/ZJvkpV4=";
+  };
+
+  prePatch = ''
+    substituteInPlace src/sql_pg.c \
+      --replace-fail "#include <postgresql/libpq-fe.h>" "#include <${postgresql}/include/libpq-fe.h>"
+    substituteInPlace doc/CMakeLists.txt \
+      --replace-fail "share/doc/gvm/html/" "\''${GMP_DIR}/doc/gvm/html/" \
+      --replace-fail "share/man/man8/" "\''${GVMD_MAN_DIR}/man/man8/"
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cmake -DSYSCONFDIR=$out/etc \
+      -DBINDIR=$out/bin \
+      -DSBINDIR=$out/sbin \
+      -DLIBDIR=$out/lib \
+      -DLOCALSTATEDIR=$out/var \
+      -DINCLUDEDIR=$out/include \
+      -DGMP_DIR=$out/share \
+      -DGVMD_MAN_DIR=$out/share \
+      -DDATADIR=$out/share \
+      -DGVM_SYSCONF_DIR=$out/etc/gvm \
+      -DGVM_DATA_DIR=$out/share/gvm \
+      -DGVM_STATE_DIR=$out/var/lib/gvm \
+      -DGVMD_STATE_DIR=$out/var/lib/gvm/gvmd \
+      -DGVM_LIB_INSTALL_DIR=$out/lib \
+      -DGVMD_RUN_DIR=$out/run/gvmd \
+      -DXSLTPROC_EXECUTABLE=${libxslt.bin}/bin/xsltproc \
+      -DINSTALL_OLD_SYNC_SCRIPTS=ON \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DSYSTEMD_SERVICE_DIR=$out/lib/systemd/system .
+
+    runHook postConfigure
+  '';
+
+  postConfigure = ''
+    mkdir -p \
+      $out/var/lib/gvm/{scap-data,cert-data,data-objects}
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      cmake
+      doxygen
+      pkg-config
+      util-linux
+      xmltoman
+    ]
+    ++ (with perl538Packages; [
+      XMLTwig
+      XMLParser
+    ])
+    ++ lib.optional stdenv.isDarwin git;
+
+  buildInputs = [
+    glib
+    gnutls
+    gpgme
+    graphviz
+    gvm-libs
+    icu
+    libbsd
+    libical
+    libidn2
+    libpkgconf
+    libselinux
+    libsepol
+    libtasn1
+    libxslt
+    openvas-scanner
+    ospd-openvas
+    p11-kit
+    pcre2
+    postgresql
+    xmltoman
+  ];
+
+  preFixup = ''
+    substituteInPlace $out/lib/systemd/system/gvmd.service \
+      --replace-fail "/run/ospd/ospd-openvas.sock" "${ospd-openvas}/run/ospd/ospd-openvas.sock"
+  '';
+
+  meta = {
+    description = "The central management service between security scanners and the user clients";
+    homepage = "https://github.com/greenbone/gvmd";
+    changelog = "https://github.com/greenbone/gvmd/releases/tag/v${version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "gvmd";
+    platforms = lib.platforms.all;
+  };
+}
