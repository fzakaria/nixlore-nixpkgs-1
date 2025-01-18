From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Sat, 18 Jan 2025 05:31:35 +0000
Message-ID: <374723.patch.943f1cb86c15@nixpkgs.nixlore.dev>
In-Reply-To: <374723@nixpkgs.nixlore.dev>
References: <374723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374723/commits/943f1cb86c15cb4cdbb082804deceab9838ac7f9
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/lp_solve/default.nix         | 39 +++++++++++++++++--
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
index 63722349629d..41c9b19e47ac 100644
--- a/pkgs/applications/science/math/lp_solve/default.nix
+++ b/pkgs/applications/science/math/lp_solve/default.nix
@@ -11,10 +11,28 @@ stdenv.mkDerivation rec {
   pname = "lp_solve";
   version = "5.5.2.11";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_source.tar.gz";
-    sha256 = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
-  };
+  srcs = [
+    (fetchurl {
+      url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_source.tar.gz";
+      sha256 = "sha256-bUq/9cxqqpM66ObBeiJt8PwLZxxDj2lxXUHQn+gfkC8=";
+    })
+    (fetchurl {
+      url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_xli_CPLEX_source.tar.gz";
+      sha256 = "sha256-iXTw+vw6eQK7OEA2C+N2UGaLEy0+iyTzi9FOGxLhFgI=";
+    })
+    (fetchurl {
+      url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_xli_LINDO_source.tar.gz";
+      sha256 = "sha256-k7dawG6ng7fVgHWbJyQhL9n/BUp04hn35RwsFdUs+YE=";
+    })
+    (fetchurl {
+      url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_xli_MPS_source.tar.gz";
+      sha256 = "sha256-RsohpMtpy/fD+1ygrqsM4EeK39UEAyxSv676KryDwtk=";
+    })
+    (fetchurl {
+      url = "mirror://sourceforge/project/lpsolve/lpsolve/${version}/lp_solve_${version}_xli_XPRESS_source.tar.gz";
+      sha256 = "sha256-ZbRgsl7jY8xsWIq12ohzRI6rALJj8iBpn4qVA6WLYIY=";
+    })
+  ];
 
   nativeBuildInputs =
     lib.optionals stdenv.hostPlatform.isDarwin [
@@ -45,6 +63,11 @@ stdenv.mkDerivation rec {
       (cd lpsolve55 && bash -x -e ${ccc})
       (cd lp_solve  && bash -x -e ${ccc})
 
+      (cd xli/xli_CPLEX  && bash -x -e ${ccc})
+      (cd xli/xli_LINDO  && bash -x -e ${ccc})
+      (cd xli/xli_MPS    && bash -x -e ${ccc})
+      (cd xli/xli_XPRESS && bash -x -e ${ccc})
+
       runHook postBuild
     '';
 
@@ -54,6 +77,10 @@ stdenv.mkDerivation rec {
     install -d -m755 $out/bin $out/lib $out/include/lpsolve
     install -m755 lp_solve/bin/*/lp_solve -t $out/bin
     install -m644 lpsolve55/bin/*/liblpsolve* -t $out/lib
+    install -m644 xli/xli_CPLEX/bin/*/libxli_CPLEX.so -t $out/lib
+    install -m644 xli/xli_LINDO/bin/*/libxli_LINDO.so -t $out/lib
+    install -m644 xli/xli_MPS/bin/*/libxli_MPS.so -t $out/lib
+    install -m644 xli/xli_XPRESS/bin/*/libxli_XPRESS.so -t $out/lib
     install -m644 lp_*.h -t $out/include/lpsolve
 
     rm $out/lib/liblpsolve*.a
@@ -62,6 +89,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  postFixup = ''
+    patchelf --add-rpath "$out/lib" "$out/bin/lp_solve"
+  '';
+
   meta = with lib; {
     description = "Mixed Integer Linear Programming (MILP) solver";
     mainProgram = "lp_solve";
