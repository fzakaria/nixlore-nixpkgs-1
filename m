From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] canvasdraw: init at 5.14
Date: Thu, 12 Sep 2024 23:05:50 +0000
Message-ID: <341468.patch.7db19a922e76@nixpkgs.nixlore.dev>
In-Reply-To: <341468@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468/commits/7db19a922e76a9948cd860d011160568be528058
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to by-name

Removed puffnfresh as a maintainer since the previous PR went stale and
I am not sure if they still want to maintain this package. Rather be
safe so they don't get mentioned if something with this does come up

Rename to canvasdraw

Co-authored-by: Saturn745 <gitcommits.8lvon@passinbox.com>

Apply suggested changes
---
 pkgs/by-name/ca/canvasdraw/package.nix | 63 ++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ca/canvasdraw/package.nix

diff --git a/pkgs/by-name/ca/canvasdraw/package.nix b/pkgs/by-name/ca/canvasdraw/package.nix
new file mode 100644
index 000000000000..e74421e0038a
--- /dev/null
+++ b/pkgs/by-name/ca/canvasdraw/package.nix
@@ -0,0 +1,63 @@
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
+}:
+
+stdenv.mkDerivation rec {
+  pname = "canvasdraw";
+  version = "5.14";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/canvasdraw/${version}/Docs%20and%20Sources/cd-${version}_Sources.tar.gz";
+    hash = "sha256-xE7cBBExyaakKTPIeaZE1r2CjWCyikuFWpzeYV/Fr08=";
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
+  ];
+
+  sourceRoot = "cd/src";
+
+  makeFlags = [
+    "USE_PKGCONFIG=Yes"
+    "USE_GTK3=Yes"
+    "cd"
+    "cdgl"
+    "cdcontextplus"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -d "$out/lib"
+    install -m644 ../lib/*/lib*.so "$out/lib"
+    install -m755 -d "$out/include"
+    install -m644 ../include/* "$out/include"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "C platform-independent graphics library, aka canvasdraw";
+    homepage = "http://www.tecgraf.puc-rio.br/cd/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ saturn745 ];
+    platforms = lib.platforms.linux;
+  };
+}
