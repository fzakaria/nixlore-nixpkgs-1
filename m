From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libqxp: init at 0.0.2
Date: Sat, 28 Jun 2025 03:12:36 +0000
Message-ID: <420682.patch.5ad7e1948b17@nixpkgs.nixlore.dev>
In-Reply-To: <420682@nixpkgs.nixlore.dev>
References: <420682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420682/commits/5ad7e1948b171ee638a57eaaceb29601b203d60e
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqxp/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/li/libqxp/package.nix

diff --git a/pkgs/by-name/li/libqxp/package.nix b/pkgs/by-name/li/libqxp/package.nix
new file mode 100644
index 000000000000..46a70cf55007
--- /dev/null
+++ b/pkgs/by-name/li/libqxp/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  pkg-config,
+  boost,
+  cppunit,
+  doxygen,
+  icu,
+  librevenge,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libqxp";
+  version = "0.0.2";
+
+  src = fetchzip {
+    url = "https://dev-www.libreoffice.org/src/libqxp/libqxp-${finalAttrs.version}.tar.xz";
+    hash = "sha256-5AcZDdmowFbsl9xJ/CPXAUL5zSNu90HgX3V0V8Pt/Rw=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    boost
+    cppunit
+    doxygen
+    icu
+    librevenge
+  ];
+
+  meta = {
+    description = "QuarkXPress import library";
+    homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libqxp";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    platforms = lib.platforms.all;
+  };
+})
