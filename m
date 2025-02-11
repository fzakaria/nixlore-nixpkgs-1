From: "drew-dirac" <drew@diracinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add cgal_5
Date: Tue, 11 Feb 2025 17:01:20 +0000
Message-ID: <381225.patch.4c43eab8ea22@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225/commits/4c43eab8ea227b648b8615c005ed8a539cdcb901
X-GitHub-Login: drew-dirac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/CGAL/5.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/CGAL/5.nix

diff --git a/pkgs/development/libraries/CGAL/5.nix b/pkgs/development/libraries/CGAL/5.nix
new file mode 100644
index 000000000000..3cd02b75cb92
--- /dev/null
+++ b/pkgs/development/libraries/CGAL/5.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  boost,
+  gmp,
+  mpfr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cgal";
+  version = "5.6.2";
+
+  src = fetchurl {
+    url = "https://github.com/CGAL/cgal/releases/download/v${version}/CGAL-${version}.tar.xz";
+    hash = "sha256-RY9g346PHy/a2TyPJOGqj0sJXMYaFPrIG5BoDXMGpC4=";
+  };
+
+  # note: optional component libCGAL_ImageIO would need zlib and opengl;
+  #   there are also libCGAL_Qt{3,4} omitted ATM
+  buildInputs = [
+    boost
+    gmp
+    mpfr
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  patches = [ ./cgal_path.patch ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Computational Geometry Algorithms Library";
+    homepage = "http://cgal.org";
+    license = with licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    platforms = platforms.all;
+    maintainers = [ maintainers.raskin ];
+  };
+}
\ No newline at end of file
