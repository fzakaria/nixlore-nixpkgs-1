From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] faustPhysicalModeling: fix strictDeps build, disable PIE
Date: Fri, 03 Jan 2025 12:57:02 +0000
Message-ID: <370582.patch.787fa53e45a7@nixpkgs.nixlore.dev>
In-Reply-To: <370582@nixpkgs.nixlore.dev>
References: <370582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370582/commits/787fa53e45a7757821b4744511e7b422323931c1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fa/faustPhysicalModeling/package.nix      | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faustPhysicalModeling/package.nix b/pkgs/by-name/fa/faustPhysicalModeling/package.nix
index 09ce68b451c9..572a04b492f4 100644
--- a/pkgs/by-name/fa/faustPhysicalModeling/package.nix
+++ b/pkgs/by-name/fa/faustPhysicalModeling/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  bash,
   fetchFromGitHub,
   faust2jaqt,
   faust2lv2,
@@ -16,28 +17,45 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-j5Qg/H7aMBZ6A8gh6v6+ICxmCZ7ya2tVF2FjueVtvHo=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     faust2jaqt
     faust2lv2
   ];
 
+  buildInputs = [
+    bash
+  ];
+
+  # ld: /nix/store/*-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/crtbegin.o:
+  #  relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
+  hardeningDisable = [ "pie" ];
+
   dontWrapQtApps = true;
 
   buildPhase = ''
+    runHook preBuild
+
     cd examples/physicalModeling
 
     for f in *MIDI.dsp; do
       faust2jaqt -time -vec -double -midi -nvoices 16 -t 99999 $f
       faust2lv2  -time -vec -double -gui -nvoices 16 -t 99999 $f
     done
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/lib/lv2 $out/bin
     mv *.lv2/ $out/lib/lv2
     for f in $(find . -executable -type f); do
       cp $f $out/bin/
     done
+    patchShebangs --host $out/bin
+
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -46,5 +64,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ magnetophon ];
+    # compiles stuff for the build platform, difficult to do properly
+    broken = stdenv.hostPlatform != stdenv.buildPlatform;
   };
 }
