From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spacebar: move to by-name
Date: Tue, 05 Nov 2024 03:09:37 +0000
Message-ID: <353749.patch.18176d9f116f@nixpkgs.nixlore.dev>
In-Reply-To: <353749@nixpkgs.nixlore.dev>
References: <353749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353749/commits/18176d9f116ffcae457f9a4b4a339e30f5c7e775
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacebar/package.nix         | 37 ++++++++++++++++++++
 pkgs/os-specific/darwin/spacebar/default.nix | 37 --------------------
 pkgs/top-level/all-packages.nix              |  3 --
 3 files changed, 37 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/sp/spacebar/package.nix
 delete mode 100644 pkgs/os-specific/darwin/spacebar/default.nix

diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
new file mode 100644
index 000000000000..535b8d5876d8
--- /dev/null
+++ b/pkgs/by-name/sp/spacebar/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  apple-sdk_12,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spacebar";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "cmacrae";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
+  };
+
+  buildInputs = [
+    apple-sdk_12
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man1/
+    cp ./bin/spacebar $out/bin/spacebar
+    cp ./doc/spacebar.1 $out/share/man/man1/spacebar.1
+  '';
+
+  meta = with lib; {
+    description = "Minimal status bar for macOS";
+    homepage = "https://github.com/cmacrae/spacebar";
+    platforms = platforms.darwin;
+    maintainers = [ maintainers.cmacrae ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/os-specific/darwin/spacebar/default.nix b/pkgs/os-specific/darwin/spacebar/default.nix
deleted file mode 100644
index 535b8d5876d8..000000000000
--- a/pkgs/os-specific/darwin/spacebar/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  apple-sdk_12,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "spacebar";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "cmacrae";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
-  };
-
-  buildInputs = [
-    apple-sdk_12
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1/
-    cp ./bin/spacebar $out/bin/spacebar
-    cp ./doc/spacebar.1 $out/share/man/man1/spacebar.1
-  '';
-
-  meta = with lib; {
-    description = "Minimal status bar for macOS";
-    homepage = "https://github.com/cmacrae/spacebar";
-    platforms = platforms.darwin;
-    maintainers = [ maintainers.cmacrae ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6ac30d7930e..f47d059d1864 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12333,9 +12333,6 @@ with pkgs;
 
   somebar = callPackage ../applications/misc/somebar { };
 
-  spacebar = callPackage ../os-specific/darwin/spacebar {
-  };
-
   speech-denoiser = callPackage ../applications/audio/speech-denoiser { };
 
   splot = haskell.lib.compose.justStaticExecutables haskellPackages.splot;
