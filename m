From: "Thomas Croft" <thomas.croft@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Luau: installs libraries + headers
Date: Fri, 03 May 2024 23:00:47 +0000
Message-ID: <308906.patch.f3dc051dc140@nixpkgs.nixlore.dev>
In-Reply-To: <308906@nixpkgs.nixlore.dev>
References: <308906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308906/commits/f3dc051dc1408cb9a472289da1341575dffe0e8a
X-GitHub-Login: thomascft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/luau/add-pkgconfig.patch     | 13 +++++
 .../development/interpreters/luau/default.nix | 57 ++++++++++++++++++-
 2 files changed, 67 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/luau/add-pkgconfig.patch

diff --git a/pkgs/development/interpreters/luau/add-pkgconfig.patch b/pkgs/development/interpreters/luau/add-pkgconfig.patch
new file mode 100644
index 000000000000..346ff275cddc
--- /dev/null
+++ b/pkgs/development/interpreters/luau/add-pkgconfig.patch
@@ -0,0 +1,13 @@
+--- /dev/null
++++ b/Luau.pc
+@@ -0,0 +1,10 @@
++prefix=@out@
++exec_prefix=${prefix}
++includedir=${prefix}/include/
++libdir=${prefix}/lib
++
++Name: Luau
++Description: A fast, small, safe, gradually typed embeddable scripting language derived from Lua
++Version: @version@
++Cflags: -I${includedir}/Luau
++Libs: -L${libdir} -lLuau.Analysis -lLuau.Ast -lLuau.Compiler -lLuau.VM
diff --git a/pkgs/development/interpreters/luau/default.nix b/pkgs/development/interpreters/luau/default.nix
index 4098d92fb451..b5eba6ebd660 100644
--- a/pkgs/development/interpreters/luau/default.nix
+++ b/pkgs/development/interpreters/luau/default.nix
@@ -15,12 +15,61 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.libunwind ];
 
+  patches = [
+    ./add-pkgconfig.patch
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 -t $out/bin luau
-    install -Dm755 -t $out/bin luau-analyze
-    install -Dm755 -t $out/bin luau-compile
+    mkdir -pv "$out/bin" "$dev/lib/pkgconfig" "$dev/include/Luau"
+
+    local execs=(
+      luau
+      luau-analyze
+      luau-ast
+      luau-bytecode
+      luau-compile
+      luau-reduce
+    )
+    for exec in "''${execs[@]}"; do
+      install -Dm755 -t "$out/bin" "$exec"
+    done
+
+    local libs=(
+      libLuau.Analysis.a
+      libLuau.Ast.a
+      libLuau.CodeGen.a
+      libLuau.Compiler.a
+      libLuau.Config.a
+      libLuau.VM.a
+      libisocline.a
+    )
+    for lib in "''${libs[@]}"; do
+      install -Dm644 -t "$dev/lib" "$lib"
+    done
+
+    local headers=(
+      $TEMPDIR/source/Analysis/include/Luau/*.h
+      $TEMPDIR/source/Ast/include/Luau/*.h
+      $TEMPDIR/source/CodeGen/include/*.h
+      $TEMPDIR/source/CodeGen/include/Luau/*.h
+      $TEMPDIR/source/Common/include/Luau/*.h
+      $TEMPDIR/source/Compiler/include/*.h
+      $TEMPDIR/source/Compiler/include/Luau/*.h
+      $TEMPDIR/source/Config/include/Luau/*.h
+      $TEMPDIR/source/VM/include/*.h
+      $TEMPDIR/source/extern/isocline/include/*.h
+    )
+
+    for header in "''${headers[@]}"; do
+      install -Dm644 -t "$dev/include/Luau" "$header"
+    done
+
+    cp -v "$TEMPDIR/source/Luau.pc" "Luau.pc"
+    substituteInPlace Luau.pc --replace-fail "@out@" "$dev"
+    substituteInPlace Luau.pc --replace-fail "@version@" "${version}"
+    install -Dm644 -t "$dev/lib/pkgconfig" Luau.pc
 
     runHook postInstall
   '';
@@ -37,6 +86,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.updateScript = gitUpdater { };
+  outputs = [ "out" "dev" ];
 
   meta = with lib; {
     description = "A fast, small, safe, gradually typed embeddable scripting language derived from Lua";
@@ -46,5 +96,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = [ ];
     mainProgram = "luau";
+    pkgConfigModules = [ "Luau" ];
   };
 }
