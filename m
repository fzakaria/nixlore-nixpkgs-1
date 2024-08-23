From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sby: Fix description. Remove duplicated inputs. --replace-fail instead of --replace. Be specific about which files patchShebangs is applied to. Run hooks in installPhase. Use btor2tools as input now that is updated
Date: Fri, 23 Aug 2024 10:54:18 +0000
Message-ID: <336745.patch.ca007776dd61@nixpkgs.nixlore.dev>
In-Reply-To: <336745@nixpkgs.nixlore.dev>
References: <336745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336745/commits/ca007776dd61f50caa8ec421d8a9bd88f60fc2fb
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sby/package.nix | 41 ++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index a7cad6dac143..a3cfb4be0ac3 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -9,6 +9,7 @@
   boolector,
   z3,
   aiger,
+  btor2tools,
   python3Packages,
   nix-update-script,
 }:
@@ -36,49 +37,53 @@ stdenv.mkDerivation rec {
     yices
     z3
     aiger
+    btor2tools
   ];
 
-  patchPhase = ''
-    patchShebangs .
+  postPatch = ''
+    patchShebangs docs/source/conf.py \
+      docs/source/conf.diff \
+      tests/autotune/*.sh \
+      tests/keepgoing/*.sh \
+      tests/junit/*.sh
 
     # Fix up Yosys imports
     substituteInPlace sbysrc/sby.py \
-      --replace "##yosys-sys-path##" \
+      --replace-fail "##yosys-sys-path##" \
                 "sys.path += [p + \"/share/yosys/python3/\" for p in [\"$out\", \"${yosys}\"]]"
 
     # Fix various executable references
     substituteInPlace sbysrc/sby_core.py \
-      --replace '"/usr/bin/env", "bash"' '"${bash}/bin/bash"' \
-      --replace ', "btormc"'             ', "${boolector}/bin/btormc"' \
-      --replace ', "aigbmc"'             ', "${aiger}/bin/aigbmc"'
+      --replace-fail '"/usr/bin/env", "bash"' '"${bash}/bin/bash"' \
+      --replace-fail ', "btormc"'             ', "${boolector}/bin/btormc"' \
+      --replace-fail ', "aigbmc"'             ', "${aiger}/bin/aigbmc"'
 
     substituteInPlace sbysrc/sby_core.py \
-      --replace '##yosys-program-prefix##' '"${yosys}/bin/"'
+      --replace-fail '##yosys-program-prefix##' '"${yosys}/bin/"'
 
     substituteInPlace sbysrc/sby.py \
-      --replace '/usr/bin/env python3' '${pythonEnv}/bin/python'
+      --replace-fail '/usr/bin/env python3' '${pythonEnv}/bin/python'
+    substituteInPlace sbysrc/sby_autotune.py \
+      --replace-fail '["btorsim", "--vcd"]' '["${btor2tools}/bin/btorsim", "--vcd"]'
+    substituteInPlace tests/make/required_tools.py \
+      --replace-fail '["btorsim", "--vcd"]' '["${btor2tools}/bin/btorsim", "--vcd"]'
   '';
 
-  buildPhase = "true";
+  dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share/yosys/python3
 
     cp sbysrc/sby_*.py $out/share/yosys/python3/
     cp sbysrc/sby.py $out/bin/sby
 
     chmod +x $out/bin/sby
+    runHook postInstall
   '';
 
   doCheck = true;
-  nativeCheckInputs = [
-    pythonEnv
-    yosys
-    boolector
-    yices
-    z3
-    aiger
-  ];
+
   checkPhase = ''
     runHook preCheck
     make test
@@ -93,7 +98,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    description = "SymbiYosys (sby) -- Front-end for Yosys-based formal verification flows";
+    description = "SymbiYosys, a front-end for Yosys-based formal verification flows";
     homepage = "https://symbiyosys.readthedocs.io/";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
