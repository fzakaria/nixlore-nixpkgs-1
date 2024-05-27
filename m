From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Mon, 27 May 2024 08:36:32 +0000
Message-ID: <315025.r2080362339@nixpkgs.nixlore.dev>
In-Reply-To: <315025@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#pullrequestreview-2080362339
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no need to override buildPhase and installPhase as you can use the the default cmake ones. suggested changes below. ~also, why use a change from 3 years ago and not the current tag -- 4.8.2.xx?~ [edit] just saw the note

suggested changes.diff
```diff
diff --git a/pkgs/by-name/ds/dssat47/package.nix b/pkgs/by-name/ds/dssat47/package.nix
index 573fa012d4e9..9ff7c6b0bcc5 100644
--- a/pkgs/by-name/ds/dssat47/package.nix
+++ b/pkgs/by-name/ds/dssat47/package.nix
@@ -1,7 +1,6 @@
 { stdenv
 , lib
 , cmake
-, makeWrapper
 , glibc
 , gfortran
 , fetchFromGitHub
@@ -9,42 +8,31 @@
     owner = "DSSAT";
     repo = "dssat-csm-data";
     rev = "v4.8.2.8";
-    sha256 = "sha256-hbSBKEvdSd1lfbemfp4Lk4/JcGMXGVjm1x7P7lmmuA0=";
+    hash = "sha256-hbSBKEvdSd1lfbemfp4Lk4/JcGMXGVjm1x7P7lmmuA0=";
   }
-, ...
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (final: {
   pname = "dssat47";
   version = "4.7.5.42";
 
   src = fetchFromGitHub {
     owner = "DSSAT";
     repo = "dssat-csm-os";
-    rev = "3ccad41098ac7c7a162f1d463bd09c82e8931845";
-    sha256 = "sha256-3/9iaz1CJ9iUOlhGvTq9b/0IiLcNZc08Qh1Ij1Ky/44=";
+    rev = "refs/tags/v${final.version}";
+    hash = "sha256-3/9iaz1CJ9iUOlhGvTq9b/0IiLcNZc08Qh1Ij1Ky/44=";
   };
-  dontUseCmakeConfigure = true;
-  nativeBuildInputs = [ cmake makeWrapper ];
+  nativeBuildInputs = [ cmake gfortran ];
 
-  buildInputs = [ gfortran ] ++ (lib.optionals stdenv.isLinux [ glibc.static ]);
+  buildInputs = lib.optionals stdenv.isLinux [ glibc.static ];
 
-  buildPhase = ''
-    runHook preBuild
-    mkdir -p build $out/bin
-    cd build
-    cmake -DCMAKE_BUILD_TYPE=RELEASE -DCMAKE_INSTALL_PREFIX=$out/bin ..
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    make install
-    mkdir -p $out/bin/Data
-    cp bin/dscsm047 $out/bin/
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/bin"
+  ];
 
-    cp -rf $src/Data/* $out/bin/Data/
-    cp -rf ${dataRepo}/* $out/bin/Data/
-    runHook postInstall
+  postInstall = ''
+    mkdir $out/bin/Data
+    cp -r $src/Data/* $out/bin/Data/
+    cp -r ${dataRepo}/* $out/bin/Data/
   '';
 
   meta = {
@@ -54,4 +42,4 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ pcboy ];
   };
-}
+})
```
