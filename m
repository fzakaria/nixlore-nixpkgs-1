From: "Maren van Otterdijk" <maren.van.otterdijk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gperftools: split output
Date: Thu, 15 Aug 2024 10:45:02 +0000
Message-ID: <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
In-Reply-To: <334825@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825/commits/9e1032c3fedebc1c798e6cdc0d66f6e1ef4780da
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gperftools/default.nix          | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
index 62e7ecbb0e95..e2daf5be95d1 100644
--- a/pkgs/development/libraries/gperftools/default.nix
+++ b/pkgs/development/libraries/gperftools/default.nix
@@ -11,6 +11,18 @@ stdenv.mkDerivation rec {
   pname = "gperftools";
   version = "2.15";
 
+  # split output to minimize dependencies on dynamic linking.
+  # tcmalloc_minimal goes into a dedicated output to further minimize
+  # the runtime dependencies of applications that just use tcmalloc
+  # as an allocator, without the profiling.
+  outputs = [
+    "out"
+    "dev"
+    "tcmalloc_minimal"
+    "lib"
+    "static"
+  ];
+
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
@@ -51,6 +63,25 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    mkdir -p $tcmalloc_minimal/lib
+    mkdir -p $static/lib
+    mv $lib/lib/*.a $static/lib/
+    mv $lib/lib/libtcmalloc_minimal.* $tcmalloc_minimal/lib/
+
+    # Ensure that metadata files know about new locations
+    substituteInPlace $dev/lib/pkgconfig/libtcmalloc_minimal.pc --replace-fail $lib $tcmalloc_minimal
+    substituteInPlace $tcmalloc_minimal/lib/libtcmalloc_minimal.la --replace-fail $lib $tcmalloc_minimal
+  '';
+
+  # static goes last to ensure dynamic libraries get priority in
+  # NIX_LDFLAGS.
+  propagatedBuildOutputs = [
+    "tcmalloc_minimal"
+    "lib"
+    "static"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/gperftools/gperftools";
     description = "Fast, multi-threaded malloc() and nifty performance analysis tools";
