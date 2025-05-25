From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Sun, 25 May 2025 17:51:25 +0000
Message-ID: <408461.r2866908477@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#pullrequestreview-2866908477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I went through and made my own pass. `installPhase` requires more files to allow y-cruncher to work properly. I also installed the various documentation and cfg files.

I tested and was able to compute digits and change tuning profiles on my 8th gen intel cpu. Feel free to add me as a maintainer if you wish as well as to to ask questions.

- edit: Removed extraneous changes to lessen diff noise.

```patch
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 308139084536..2f71db18dbb7 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -2,7 +2,6 @@
   stdenvNoCC,
   lib,
   fetchurl,
-  autoPatchelfHook,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "y-cruncher";
@@ -13,25 +12,54 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
   };
 
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp -r y-cruncher\ v${finalAttrs.version}-static/* $out/bin/
-    chmod +x $out/bin/y-cruncher
+    install -Dm755 y-cruncher -t $out/bin/
+    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t $out/bin/Binaries/
+
+    install -Dm644 "Command Lines.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Read Me.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Username.txt" -t $out/share/doc/y-cruncher/
+
+    install -Dm644 Binaries/*.txt -t $out/share/doc/y-cruncher/
+    install -Dm644 Binaries/Digits/*.txt -t $out/share/doc/y-cruncher/
+    install -Dm644 Custom\ Formulas/*.cfg -t $out/lib/y-cruncher/
+    install -Dm644 Custom\ Formulas/*.txt -t $out/lib/y-cruncher/
 
     runHook postInstall
   '';
 
   meta = {
     description = "Compute Pi and other constants to billions of digits";
+    longDescription = ''
+      How fast can your computer compute Pi?
+
+      y-cruncher is a program that can compute Pi and other constants
+      to trillions of digits.
+
+      It is the first of its kind that is multi-threaded and scalable
+      to multi-core systems. Ever since its launch in 2009, it has
+      become a common benchmarking and stress-testing application for
+      overclockers and hardware enthusiasts.
+
+      y-cruncher has been used to set several world records for the
+      most digits of Pi ever computed.
+    '';
     homepage = "https://www.numberworld.org/y-cruncher/";
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ savalet ];
+    downloadPage = "https://www.numberworld.org/y-cruncher/#Download";
+    changelog = "https://www.numberworld.org/y-cruncher/version_history.html";
+    license = with lib.licenses; [
+      unfree
+      asl20 # Apache Commons + HTTP Client
+      bsd3 # Intel Cilk Run-Time Library
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      savalet
+      normalcea
+    ];
+    mainProgram = "y-cruncher";
+    platforms = [ "x86_64-linux" ];
   };
 })
```
