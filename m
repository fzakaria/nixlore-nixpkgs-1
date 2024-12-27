From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: reenable tests of packages affected with the test-threads issue
Date: Fri, 27 Dec 2024 17:24:33 +0000
Message-ID: <368593.patch.12226d4944b9@nixpkgs.nixlore.dev>
In-Reply-To: <368593@nixpkgs.nixlore.dev>
References: <368593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368593/commits/12226d4944b9be75524862eab42adf230d21e62e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ca/carl/package.nix        |  2 +-
 pkgs/by-name/gl/glitter/package.nix     |  6 ------
 pkgs/by-name/ls/lsd/package.nix         |  7 ++++---
 pkgs/by-name/na/navi/package.nix        |  5 -----
 pkgs/by-name/sf/sfz/package.nix         |  3 ---
 pkgs/by-name/ti/tidy-viewer/package.nix |  6 ------
 pkgs/by-name/ty/typst/package.nix       |  6 ------
 pkgs/by-name/wa/wasm-tools/package.nix  | 11 +++--------
 8 files changed, 8 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ca/carl/package.nix b/pkgs/by-name/ca/carl/package.nix
index 2edda72c7951..a8f317d97138 100644
--- a/pkgs/by-name/ca/carl/package.nix
+++ b/pkgs/by-name/ca/carl/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-+l11eP+1qKrWbZhyUJgQ8FgQ+2rncx778F5RPzCfvV4=";
   };
 
-  doCheck = false;
+  dontUseCargoParallelTests = true;
 
   cargoHash = "sha256-nBl34szwEQX26MibfT10E55czYXN3/9W3y2z936KqTc=";
 
diff --git a/pkgs/by-name/gl/glitter/package.nix b/pkgs/by-name/gl/glitter/package.nix
index 14e783a00be9..94f64756eedf 100644
--- a/pkgs/by-name/gl/glitter/package.nix
+++ b/pkgs/by-name/gl/glitter/package.nix
@@ -27,12 +27,6 @@ rustPlatform.buildRustPackage rec {
     git init
   '';
 
-  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  checkFlags = [
-    "--skip"
-    "runs_correctly"
-  ];
-
   meta = with lib; {
     description = "Git wrapper that allows you to compress multiple commands into one";
     homepage = "https://github.com/milo123459/glitter";
diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index 98c2e8dfc8b1..201769b5361f 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -23,6 +23,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-yyXFtMyiMq6TaN9/7+BaBERHgubeA8SJGOr08Mn3RnY=";
 
+  checkFlags = [
+    "--skip=git::tests::test_git_workflow"
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     pandoc
@@ -40,9 +44,6 @@ rustPlatform.buildRustPackage rec {
       --zsh $releaseDir/build/lsd-*/out/_lsd
   '';
 
-  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  doCheck = false;
-
   passthru.tests.version = testers.testVersion { package = lsd; };
 
   meta = {
diff --git a/pkgs/by-name/na/navi/package.nix b/pkgs/by-name/na/navi/package.nix
index 78ad846cf2d6..ee967e7bacbc 100644
--- a/pkgs/by-name/na/navi/package.nix
+++ b/pkgs/by-name/na/navi/package.nix
@@ -33,11 +33,6 @@ rustPlatform.buildRustPackage rec {
       --prefix PATH : ${lib.makeBinPath ([ wget ] ++ lib.optionals withFzf [ fzf ])}
   '';
 
-  checkFlags = [
-    # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-    "--skip=test_parse_variable_line"
-  ];
-
   meta = with lib; {
     description = "Interactive cheatsheet tool for the command-line and application launchers";
     homepage = "https://github.com/denisidoro/navi";
diff --git a/pkgs/by-name/sf/sfz/package.nix b/pkgs/by-name/sf/sfz/package.nix
index c50f9985dbb2..b235f114e053 100644
--- a/pkgs/by-name/sf/sfz/package.nix
+++ b/pkgs/by-name/sf/sfz/package.nix
@@ -17,9 +17,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-MgbK39xAr8g9F+1MXZiw5rE/PsgQPcLZ2ZV6LiQbA24=";
 
-  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  doCheck = false;
-
   meta = with lib; {
     description = "Simple static file serving command-line tool written in Rust";
     homepage = "https://github.com/weihanglo/sfz";
diff --git a/pkgs/by-name/ti/tidy-viewer/package.nix b/pkgs/by-name/ti/tidy-viewer/package.nix
index 2e211df3f504..d8a130057c47 100644
--- a/pkgs/by-name/ti/tidy-viewer/package.nix
+++ b/pkgs/by-name/ti/tidy-viewer/package.nix
@@ -17,12 +17,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-pIGuBP0a4jWFzkQfqvxQUrBmqYjhERVyEbZvL7g5hRM=";
 
-  # this test parses command line arguments
-  # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  checkFlags = [
-    "--skip=build_reader_can_create_reader_without_file_specified"
-  ];
-
   meta = with lib; {
     description = "Cross-platform CLI csv pretty printer that uses column styling to maximize viewer enjoyment";
     mainProgram = "tidy-viewer";
diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index d77e889a5ea6..b8a814a075dc 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -41,12 +41,6 @@ rustPlatform.buildRustPackage rec {
     OPENSSL_NO_VENDOR = true;
   };
 
-  postPatch = ''
-    # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
-    substituteInPlace tests/src/tests.rs --replace-fail 'ARGS.num_threads' 'ARGS.test_threads'
-    substituteInPlace tests/src/args.rs --replace-fail 'num_threads' 'test_threads'
-  '';
-
   postInstall = ''
     installManPage crates/typst-cli/artifacts/*.1
     installShellCompletion \
diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
index 3b520c2d3f6c..f21a77ae6c62 100644
--- a/pkgs/by-name/wa/wasm-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-tools/package.nix
@@ -23,14 +23,9 @@ rustPlatform.buildRustPackage rec {
     "--package"
     "wasm-tools"
   ];
-  cargoTestFlags =
-    [ "--all" ]
-    ++
-    # Due to https://github.com/bytecodealliance/wasm-tools/issues/1820
-    [
-      "--"
-      "--test-threads=1"
-    ];
+
+  # Due to https://github.com/bytecodealliance/wasm-tools/issues/1820
+  dontUseCargoParallelTests = true;
 
   meta = with lib; {
     description = "Low level tooling for WebAssembly in Rust";
