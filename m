From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc: add missing phase hooks
Date: Mon, 07 Apr 2025 15:51:09 +0000
Message-ID: <396846.patch.97c3893386ce@nixpkgs.nixlore.dev>
In-Reply-To: <396846@nixpkgs.nixlore.dev>
References: <396846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396846/commits/97c3893386ce9a2d510a171a0c582721bbeee949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../special/checkpoint-build.section.md       |  4 +++
 .../trivial-build-helpers.chapter.md          |  4 +++
 doc/doc-support/lib-function-docs.nix         |  4 +++
 doc/doc-support/package.nix                   |  8 +++++
 doc/languages-frameworks/agda.section.md      |  4 +++
 doc/languages-frameworks/bower.section.md     | 12 ++++++-
 doc/languages-frameworks/dlang.section.md     |  2 ++
 .../emscripten.section.md                     | 18 ++++++++--
 doc/languages-frameworks/gradle.section.md    |  4 +++
 doc/languages-frameworks/java.section.md      |  2 ++
 .../javascript.section.md                     | 15 +++++++-
 doc/languages-frameworks/lisp.section.md      |  4 +++
 doc/languages-frameworks/maven.section.md     | 36 +++++++++++++++++++
 doc/languages-frameworks/swift.section.md     |  4 +++
 doc/languages-frameworks/texlive.section.md   |  2 ++
 doc/packages/weechat.section.md               |  4 +++
 doc/stdenv/stdenv.chapter.md                  | 10 +++++-
 17 files changed, 132 insertions(+), 5 deletions(-)

diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index a1ce5608f246..649480bc967b 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -36,7 +36,11 @@ let
   changedHello = pkgs.hello.overrideAttrs (_: {
     doCheck = false;
     patchPhase = ''
+      runHook prePatch
+
       sed -i 's/Hello, world!/Hello, Nix!/g' src/hello.c
+
+      runHook postPatch
     '';
   });
 in mkCheckpointBuild changedHello helloCheckpoint
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 9e818be674b4..930b7f56c2c2 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -378,7 +378,11 @@ writeTextFile {
   executable = true;
   destination = "/some/subpath/my-cool-script";
   checkPhase = ''
+    runHook preCheck
+
     ${pkgs.shellcheck}/bin/shellcheck $out/some/subpath/my-cool-script
+
+    runHook postCheck
   '';
   meta = {
     license = pkgs.lib.licenses.cc0;
diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index e6c08dabb5b0..bb81b50fddef 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -102,6 +102,8 @@ stdenvNoCC.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     cd ..
 
     export NIX_STATE_DIR=$(mktemp -d)
@@ -143,5 +145,7 @@ stdenvNoCC.mkDerivation {
     ) libsets}
 
     echo '```' >> "$out/index.md"
+
+    runHook postInstall
   '';
 }
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index f316656a585c..483514066f2f 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -48,6 +48,8 @@ stdenvNoCC.mkDerivation (
     '';
 
     buildPhase = ''
+      runHook preBuild
+
       substituteInPlace ./languages-frameworks/python.section.md \
         --subst-var-by python-interpreter-table "$(<"${pythonInterpreterTable}")"
 
@@ -83,9 +85,13 @@ stdenvNoCC.mkDerivation (
         --section-toc-depth 1 \
         manual.md \
         out/index.html
+
+      runHook postBuild
     '';
 
     installPhase = ''
+      runHook preInstall
+
       dest="$out/share/doc/nixpkgs"
       mkdir -p "$(dirname "$dest")"
       mv out "$dest"
@@ -96,6 +102,8 @@ stdenvNoCC.mkDerivation (
       mkdir -p $out/nix-support/
       echo "doc manual $dest manual.html" >> $out/nix-support/hydra-build-products
       echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
+
+      runHook postInstall
     '';
 
     passthru = {
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index cf5af39cab11..fac090aa4b16 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -200,8 +200,12 @@ mkDerivation {
   libraryName = "IAL-1.3";
 
   buildPhase = ''
+    runHook preBuild
+
     patchShebangs find-deps.sh
     make
+
+    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
index 346852c49426..28c212b53307 100644
--- a/doc/languages-frameworks/bower.section.md
+++ b/doc/languages-frameworks/bower.section.md
@@ -97,12 +97,22 @@ pkgs.stdenv.mkDerivation {
   };
 
   buildPhase = ''
+    runHook preBuild
+
     cp --reflink=auto --no-preserve=mode -R $bowerComponents/bower_components . # note 2
     export HOME=$PWD # note 3
     ${pkgs.nodePackages.gulp}/bin/gulp build # note 4
+
+    runHook postBuild
   '';
 
-  installPhase = "mv gulpdist $out";
+  installPhase = ''
+    runHook preInstall
+
+    mv gulpdist $out
+
+    runHook postInstall
+  '';
 }
 ```
 
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index 6e9edefc5e0f..439f30610733 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -36,7 +36,9 @@ buildDubPackage rec {
 
   installPhase = ''
     runHook preInstall
+
     install -Dm755 btdu -t $out/bin
+
     runHook postInstall
   '';
 }
diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
index d1ed62d0503f..e70584f0cf87 100644
--- a/doc/languages-frameworks/emscripten.section.md
+++ b/doc/languages-frameworks/emscripten.section.md
@@ -45,9 +45,11 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
   buildInputs = old.buildInputs ++ [ pkg-config ];
   # we need to reset this setting!
   env = (old.env or { }) // { NIX_CFLAGS_COMPILE = ""; };
+
+  # Some tests require writing at $HOME
+  nativeBuildInputs = old.nativeBuildInputs ++ [ writableTmpDirAsHomeHook ];
+
   configurePhase = ''
-    # FIXME: Some tests require writing at $HOME
-    HOME=$TMPDIR
     runHook preConfigure
 
     #export EMCC_DEBUG=2
@@ -58,12 +60,22 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
   dontStrip = true;
   outputs = [ "out" ];
   buildPhase = ''
+    runHook preBuild
+
     emmake make
+
+    runHook postBuild
   '';
   installPhase = ''
+    runHook preInstall
+
     emmake make install
+
+    runHook postInstall
   '';
   checkPhase = ''
+    runHook preCheck
+
     echo "================= testing zlib using node ================="
 
     echo "Compiling a custom test"
@@ -82,6 +94,8 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
       echo "it seems to work! very good."
     fi
     echo "================= /testing zlib using node ================="
+
+    runHook postCheck
   '';
 
   postPatch = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
index 762c8003a7a7..e19f42cd631e 100644
--- a/doc/languages-frameworks/gradle.section.md
+++ b/doc/languages-frameworks/gradle.section.md
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/{bin,share/pdftk}
     cp build/libs/pdftk-all.jar $out/share/pdftk
 
@@ -48,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "-jar $out/share/pdftk/pdftk-all.jar"
 
     cp ${finalAttrs.src}/pdftk.1 $out/share/man/man1
+
+    runHook postInstall
   '';
 
   meta.sourceProvenance = with lib.sourceTypes; [
diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index 5208a6388a32..056e82207418 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
 
   buildPhase = ''
     runHook preBuild
+
     ant # build the project using ant
+
     runHook postBuild
   '';
 
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 7343945feb3c..8cccd4a51494 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -621,9 +621,14 @@ It's important to use the `--offline` flag. For example if you script is `"build
 
 ```nix
 {
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
   buildPhase = ''
-    export HOME=$(mktemp -d)
+    runHook preBuild
+
     yarn --offline build
+
+    runHook postBuild
   '';
 }
 ```
@@ -641,7 +646,11 @@ The configure phase can sometimes fail because it makes many assumptions which m
 ```nix
 {
   configurePhase = ''
+    runHook preConfigure
+
     ln -s $node_modules node_modules
+
+    runHook postConfigure
   '';
 }
 ```
@@ -651,8 +660,12 @@ or if you need a writeable node_modules directory:
 ```nix
 {
   configurePhase = ''
+    runHook preConfigure
+
     cp -r $node_modules node_modules
     chmod +w node_modules
+
+    runHook postConfigure
   '';
 }
 ```
diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index 7eced0e3cf07..eed6161d3a95 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -58,7 +58,11 @@ Such a Lisp can be now used e.g. to compile your sources:
 ```nix
 {
   buildPhase = ''
+    runHook preBuild
+
     ${sbcl'}/bin/sbcl --load my-build-file.lisp
+
+    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 3a6407da326b..98fe4c7bf70b 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -27,11 +27,15 @@ maven.buildMavenPackage rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
     makeWrapper ${jre}/bin/java $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
+
+    runHook postInstall
   '';
 
   meta = {
@@ -289,16 +293,24 @@ stdenv.mkDerivation {
   buildInputs = [ maven ];
   src = ./.; # or fetchFromGitHub, cleanSourceWith, etc
   buildPhase = ''
+    runHook preBuild
+
     mvn package -Dmaven.repo.local=$out
+
+    runHook postBuild
   '';
 
   # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
   installPhase = ''
+    runHook preInstall
+
     find $out -type f \
       -name \*.lastUpdated -or \
       -name resolver-status.properties -or \
       -name _remote.repositories \
       -delete
+
+    runHook postInstall
   '';
 
   # don't do any fixup
@@ -348,12 +360,20 @@ in stdenv.mkDerivation rec {
   buildInputs = [ maven ];
 
   buildPhase = ''
+    runHook preBuild
+
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm644 target/${pname}-${version}.jar $out/share/java
+
+    runHook postInstall
   '';
 }
 ```
@@ -406,11 +426,17 @@ in stdenv.mkDerivation rec {
   buildInputs = [ maven ];
 
   buildPhase = ''
+    runHook preBuild
+
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
 
     classpath=$(find ${repository} -name "*.jar" -printf ':%h/%f');
@@ -420,6 +446,8 @@ in stdenv.mkDerivation rec {
     makeWrapper ${jre}/bin/java $out/bin/${pname} \
           --add-flags "-classpath $out/share/java/${pname}-${version}.jar:''${classpath#:}" \
           --add-flags "Main"
+
+    runHook postInstall
   '';
 }
 ```
@@ -484,11 +512,17 @@ in stdenv.mkDerivation rec {
   buildInputs = [ maven ];
 
   buildPhase = ''
+    runHook preBuild
+
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
 
     # create a symbolic link for the repository directory
@@ -499,6 +533,8 @@ in stdenv.mkDerivation rec {
     # this should be the paths from the dependency derivation
     makeWrapper ${jre}/bin/java $out/bin/${pname} \
           --add-flags "-jar $out/share/java/${pname}-${version}.jar"
+
+    runHook postInstall
   '';
 }
 ```
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 434df0dc81c6..80352f284fa2 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -97,12 +97,16 @@ stdenv.mkDerivation rec {
   configurePhase = generated.configure;
 
   installPhase = ''
+    runHook preInstall
+
     # This is a special function that invokes swiftpm to find the location
     # of the binaries it produced.
     binPath="$(swiftpmBinPath)"
     # Now perform any installation steps.
     mkdir -p $out/bin
     cp $binPath/myproject $out/bin/
+
+    runHook postInstall
   '';
 }
 ```
diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index a31a4357a22f..1976ca3d42db 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -89,7 +89,9 @@ Release 23.11 ships with a new interface that will eventually replace `texlive.c
 
     installPhase = ''
       runHook preInstall
+
       install -Dm644 $src/fonts/opentype/nowacki/iwona/*.otf -t $out/share/fonts/opentype
+
       runHook postInstall
     '';
   }
diff --git a/doc/packages/weechat.section.md b/doc/packages/weechat.section.md
index 295397f476b0..b056decee3e8 100644
--- a/doc/packages/weechat.section.md
+++ b/doc/packages/weechat.section.md
@@ -77,9 +77,13 @@ stdenv.mkDerivation {
   };
   passthru.scripts = [ "foo.py" "bar.lua" ];
   installPhase = ''
+    runHook preInstall
+
     mkdir $out/share
     cp foo.py $out/share
     cp bar.lua $out/share
+
+    runHook postInstall
   '';
 }
 ```
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 80059a78733c..4824a72e5525 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -51,12 +51,20 @@ stdenv.mkDerivation {
   version = "4.5";
   # ...
   buildPhase = ''
+    runHook preBuild
+
     gcc foo.c -o foo
+
+    runHook postBuild
   '';
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp foo $out/bin
-  '';
+
+    runHook postInstall
+'';
 }
 ```
 
