From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] postgresql: age graph engine registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:02 +0000
Message-ID: <334365.patch.3a4372634955@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/3a4372634955780be508b293ebab74e1784acdd9
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/age.nix | 48 +++++++++++++------------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index b80d1c203b2c..26baa649e2b9 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -34,33 +34,37 @@ stdenv.mkDerivation rec {
     install -D -t $out/share/postgresql/extension *.control
   '';
 
-  passthru.tests = stdenv.mkDerivation {
-    inherit version src;
+  passthru = {
+    shared_preload_library = "age";
 
-    pname = "age-regression";
+    tests = stdenv.mkDerivation {
+      inherit version src;
 
-    dontConfigure = true;
+      pname = "age-regression";
 
-    buildPhase = let
-      postgresqlAge = postgresql.withPackages (ps: [ ps.age ]);
-    in ''
-      # The regression tests need to be run in the order specified in the Makefile.
-      echo -e "include Makefile\nfiles:\n\t@echo \$(REGRESS)" > Makefile.regress
-      REGRESS_TESTS=$(make -f Makefile.regress files)
+      dontConfigure = true;
 
-      ${lib.getDev postgresql}/lib/pgxs/src/test/regress/pg_regress \
-        --inputdir=./ \
-        --bindir='${postgresqlAge}/bin' \
-        --encoding=UTF-8 \
-        --load-extension=age \
-        --inputdir=./regress --outputdir=./regress --temp-instance=./regress/instance \
-        --port=61958 --dbname=contrib_regression \
-        $REGRESS_TESTS
-    '';
+      buildPhase = let
+        postgresqlAge = postgresql.withPackages (ps: [ ps.age ]);
+      in ''
+        # The regression tests need to be run in the order specified in the Makefile.
+        echo -e "include Makefile\nfiles:\n\t@echo \$(REGRESS)" > Makefile.regress
+        REGRESS_TESTS=$(make -f Makefile.regress files)
 
-    installPhase = ''
-      touch $out
-    '';
+        ${lib.getDev postgresql}/lib/pgxs/src/test/regress/pg_regress \
+          --inputdir=./ \
+          --bindir='${postgresqlAge}/bin' \
+          --encoding=UTF-8 \
+          --load-extension=age \
+          --inputdir=./regress --outputdir=./regress --temp-instance=./regress/instance \
+          --port=61958 --dbname=contrib_regression \
+          $REGRESS_TESTS
+      '';
+
+      installPhase = ''
+        touch $out
+      '';
+    };
   };
 
   meta = with lib; {
