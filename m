From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cg3: 1.3.9 -> 1.5.1
Date: Thu, 17 Apr 2025 23:05:13 +0000
Message-ID: <399616.patch.7ddea363380b@nixpkgs.nixlore.dev>
In-Reply-To: <399616@nixpkgs.nixlore.dev>
References: <399616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399616/commits/7ddea363380b2e5bb4298504f1502ed94acd414b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cg3/package.nix | 102 ++++++++++++++++----------------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/cg/cg3/package.nix b/pkgs/by-name/cg/cg3/package.nix
index e4e142d641ee..6423db36f790 100644
--- a/pkgs/by-name/cg/cg3/package.nix
+++ b/pkgs/by-name/cg/cg3/package.nix
@@ -7,64 +7,64 @@
   cmake,
   icu,
   boost,
+  pkg-config,
+  sqlite,
+  cg3,
 }:
 
-let
-  cg3 = stdenv.mkDerivation rec {
-    pname = "cg3";
-    version = "1.3.9";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cg3";
+  version = "1.5.1";
 
-    src = fetchFromGitHub {
-      owner = "GrammarSoft";
-      repo = "cg3";
-      rev = "v${version}";
-      sha256 = "sha256-TiEhhk90w5GibGZ4yalIf+4qLA8NoU6+GIPN6QNTz2A=";
-    };
-
-    nativeBuildInputs = [
-      cmake
-    ];
+  src = fetchFromGitHub {
+    owner = "GrammarSoft";
+    repo = "cg3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R3ePghkr4m6FmiHfhPVdLRAJaipIBhGLOX0Hz1nNPv4=";
+  };
 
-    buildInputs = [
-      icu
-      boost
-    ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
-    doCheck = true;
+  buildInputs = [
+    icu
+    boost
+    sqlite
+  ];
 
-    postFixup = ''
-      substituteInPlace "$out"/lib/pkgconfig/cg3.pc \
-        --replace '=''${prefix}//' '=/'
-    '';
+  doCheck = true;
 
-    passthru.tests.minimal =
-      runCommand "${pname}-test"
-        {
-          buildInputs = [
-            cg3
-            dieHook
-          ];
-        }
-        ''
-          echo 'DELIMITERS = "."; ADD (tag) (*);' >grammar.cg3
-          printf '"<a>"\n\t"a" tag\n\n' >want.txt
-          printf '"<a>"\n\t"a"\n\n' | vislcg3 -g grammar.cg3 >got.txt
-          diff -s want.txt got.txt || die "Grammar application did not produce expected parse"
-          touch $out
-        '';
+  postFixup = ''
+    substituteInPlace "$out"/lib/pkgconfig/cg3.pc \
+      --replace-fail '=''${prefix}//' '=/'
+  '';
 
-    # TODO, consider optionals:
-    # - Enable tcmalloc unless darwin?
-    # - Enable python bindings?
+  passthru.tests.minimal =
+    runCommand "cg3-test"
+      {
+        buildInputs = [
+          cg3
+          dieHook
+        ];
+      }
+      ''
+        echo 'DELIMITERS = "."; ADD (tag) (*);' >grammar.cg3
+        printf '"<a>"\n\t"a" tag\n\n' >want.txt
+        printf '"<a>"\n\t"a"\n\n' | vislcg3 -g grammar.cg3 >got.txt
+        diff -s want.txt got.txt || die "Grammar application did not produce expected parse"
+        touch $out
+      '';
 
-    meta = with lib; {
-      homepage = "https://github.com/GrammarSoft/cg3";
-      description = "Constraint Grammar interpreter, compiler and applicator vislcg3";
-      maintainers = with maintainers; [ unhammer ];
-      license = licenses.gpl3Plus;
-      platforms = platforms.all;
-    };
+  # TODO, consider optionals:
+  # - Enable tcmalloc unless darwin?
+  # - Enable python bindings?
+  meta = {
+    homepage = "https://github.com/GrammarSoft/cg3";
+    description = "Constraint Grammar interpreter, compiler and applicator vislcg3";
+    maintainers = with lib.maintainers; [ unhammer ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
   };
-
-in
-cg3
+})
