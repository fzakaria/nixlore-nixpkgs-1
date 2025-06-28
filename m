From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libpagemaker: init at 0.0.4
Date: Sat, 28 Jun 2025 03:12:34 +0000
Message-ID: <420682.patch.854270d45fd1@nixpkgs.nixlore.dev>
In-Reply-To: <420682@nixpkgs.nixlore.dev>
References: <420682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420682/commits/854270d45fd1e84a75da3a6dbab2dedef6fcb769
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpagemaker/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/li/libpagemaker/package.nix

diff --git a/pkgs/by-name/li/libpagemaker/package.nix b/pkgs/by-name/li/libpagemaker/package.nix
new file mode 100644
index 000000000000..4edb59e9d992
--- /dev/null
+++ b/pkgs/by-name/li/libpagemaker/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  fetchpatch,
+  pkg-config,
+  boost,
+  doxygen,
+  librevenge,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpagemaker";
+  version = "0.0.4";
+
+  src = fetchzip {
+    url = "https://dev-www.libreoffice.org/src/libpagemaker/libpagemaker-${finalAttrs.version}.tar.xz";
+    hash = "sha256-fAtCNbP0fI2LxTOPPh5zbdF50wWhsrfSoNFPVU9tBas=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    boost
+    doxygen
+    librevenge
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libpagemaker/-/raw/main/libpagemaker-0.0.4-const-ref-exception.patch?ref_type=heads";
+      hash = "sha256-yZbiLAZHgzygGetiuoKiQS010pRfZTi2CbAAxQdCZbs=";
+    })
+  ];
+
+  meta = {
+    description = "Adobe PageMaker import library";
+    homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libpagemaker";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.all;
+  };
+})
