From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libfreehand: init at 0.1.2
Date: Sat, 28 Jun 2025 03:12:33 +0000
Message-ID: <420682.patch.201e8fa44056@nixpkgs.nixlore.dev>
In-Reply-To: <420682@nixpkgs.nixlore.dev>
References: <420682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420682/commits/201e8fa440565e2180ec4b01c5d20e59cd1b4fb9
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfreehand/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/libfreehand/package.nix

diff --git a/pkgs/by-name/li/libfreehand/package.nix b/pkgs/by-name/li/libfreehand/package.nix
new file mode 100644
index 000000000000..3a7ae6f8565e
--- /dev/null
+++ b/pkgs/by-name/li/libfreehand/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  fetchpatch,
+  perl,
+  pkg-config,
+  boost,
+  cppunit,
+  doxygen,
+  gperf,
+  icu,
+  lcms2,
+  librevenge,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfreehand";
+  version = "0.1.2";
+
+  src = fetchzip {
+    url = "https://dev-www.libreoffice.org/src/libfreehand/libfreehand-${finalAttrs.version}.tar.xz";
+    hash = "sha256-0icEGnTtYveP24FbYjRB7tFW/TquSOszbqZspHAhQ7I=";
+  };
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    cppunit
+    doxygen
+    gperf
+    icu
+    lcms2
+    librevenge
+    zlib
+  ];
+
+  configureFlags = [ "--disable-werror" ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libfreehand/-/raw/main/libfreehand-0.1.2-icu-fix.patch?ref_type=heads";
+      hash = "sha256-SRkcF+FRkFdueLSTOMYWo6+CCl05f0OBP6G5VrXRyCw=";
+    })
+  ];
+
+  meta = {
+    description = "Adobe Freehand import library";
+    homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libfreehand";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.all;
+  };
+})
