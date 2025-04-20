From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] - Added pkgconfig generation for kissat
Date: Sun, 20 Apr 2025 09:18:55 +0000
Message-ID: <400299.patch.d219bd087493@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/d219bd087493d4cf148011736decdbf6cd980a4b
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kissat/package.nix | 58 +++++++++++++++++++++++-------
 1 file changed, 45 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ki/kissat/package.nix b/pkgs/by-name/ki/kissat/package.nix
index 94c54694dee6..93cdc7060752 100644
--- a/pkgs/by-name/ki/kissat/package.nix
+++ b/pkgs/by-name/ki/kissat/package.nix
@@ -4,8 +4,25 @@
   fetchFromGitHub,
   drat-trim,
   p7zip,
+  pkg-config,
 }:
 
+let
+  # Early meta to reference in pkgconfig generation
+  meta = with lib; {
+    description = "'keep it simple and clean bare metal SAT solver' written in C";
+    mainProgram = "kissat";
+    longDescription = ''
+      Kissat is a "keep it simple and clean bare metal SAT solver" written in C.
+      It is a port of CaDiCaL back to C with improved data structures,
+      better scheduling of inprocessing and optimized algorithms and implementation.
+    '';
+    maintainers = with maintainers; [ shnarazk ];
+    platforms = platforms.unix;
+    license = licenses.mit;
+    homepage = "https://fmv.jku.at/kissat";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "kissat";
   version = "4.0.2";
@@ -23,6 +40,10 @@ stdenv.mkDerivation rec {
     "lib"
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   nativeCheckInputs = [
     drat-trim
     p7zip
@@ -37,6 +58,14 @@ stdenv.mkDerivation rec {
   dontAddPrefix = true;
   setOutputFlags = false;
 
+  configurePhase = ''
+    ./configure
+  '';
+
+  buildPhase = ''
+    make -j$NIX_BUILD_CORES
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -46,20 +75,23 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/share/doc/kissat/"
     install -Dm0644 {LICEN?E,README*,VERSION} "$out/share/doc/kissat/"
 
+    # Create pkgconfig
+    mkdir -p $dev/lib/pkgconfig
+    cat > $dev/lib/pkgconfig/kissat.pc <<EOF
+    prefix=${placeholder "dev"}
+    exec_prefix=\''${prefix}
+    libdir=${placeholder "lib"}/lib
+    includedir=\''${prefix}/include
+
+    Name: ${pname}
+    Description: ${meta.description}
+    Version: ${version}
+    Libs: -L\''${libdir} -lkissat
+    Cflags: -I\''${includedir}
+    EOF
+
     runHook postInstall
   '';
 
-  meta = with lib; {
-    description = "'keep it simple and clean bare metal SAT solver' written in C";
-    mainProgram = "kissat";
-    longDescription = ''
-      Kissat is a "keep it simple and clean bare metal SAT solver" written in C.
-      It is a port of CaDiCaL back to C with improved data structures,
-      better scheduling of inprocessing and optimized algorithms and implementation.
-    '';
-    maintainers = with maintainers; [ shnarazk ];
-    platforms = platforms.unix;
-    license = licenses.mit;
-    homepage = "https://fmv.jku.at/kissat";
-  };
+  inherit meta;
 }
