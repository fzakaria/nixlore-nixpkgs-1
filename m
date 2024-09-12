From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] imtoolkit: init at 3.15
Date: Thu, 12 Sep 2024 23:05:51 +0000
Message-ID: <341468.patch.c81f0ea7da88@nixpkgs.nixlore.dev>
In-Reply-To: <341468@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468/commits/c81f0ea7da887c27fce94ad36211fbbfec269ba2
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to by-name

Remove puffnfresh as a maintainer and format

Rename to imtoolkit

Co-authored-by: Saturn745 <gitcommits.8lvon@passinbox.com>

Apply suggested changes
---
 pkgs/by-name/im/imtoolkit/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/im/imtoolkit/package.nix

diff --git a/pkgs/by-name/im/imtoolkit/package.nix b/pkgs/by-name/im/imtoolkit/package.nix
new file mode 100644
index 000000000000..611236941de7
--- /dev/null
+++ b/pkgs/by-name/im/imtoolkit/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  lsb-release,
+  which,
+  pkg-config,
+  gtk3,
+  fontconfig,
+  ftgl,
+  libGLU,
+  fftw,
+  fftwFloat,
+  lua,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "imtoolkit";
+  version = "3.15";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/imtoolkit/${version}/Docs%20and%20Sources/im-${version}_Sources.tar.gz";
+    hash = "sha256-NsxCV/j1+BEouFS7O+KcXL3QkUdlKPMVr2ZtCTC5tX4=";
+  };
+
+  nativeBuildInputs = [
+    lsb-release
+    which
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    fontconfig
+    ftgl
+    libGLU
+    fftw
+    fftwFloat
+    lua
+  ];
+
+  sourceRoot = "im/src";
+
+  installPhase = ''
+    install -m755 -d "$out/lib"
+    install -m644 ../lib/*/lib*.so "$out/lib"
+    install -m755 -d "$out/include"
+    install -m644 ../include/* "$out/include"
+  '';
+
+  meta = {
+    description = "Toolkit for Digital Imaging";
+    homepage = "http://www.tecgraf.puc-rio.br/im/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ saturn745 ];
+    platforms = lib.platforms.linux;
+  };
+}
