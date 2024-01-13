From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] opengrm-ngram: migrate to by-name
Date: Sat, 13 Jan 2024 05:34:13 +0000
Message-ID: <280667.patch.385908392348@nixpkgs.nixlore.dev>
In-Reply-To: <280667@nixpkgs.nixlore.dev>
References: <280667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280667/commits/3859083923487b1a47bb4a42fe17f818dd284d25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengrm-ngram/package.nix     | 25 +++++++++++++++++++
 .../libraries/opengrm-ngram/default.nix       | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/op/opengrm-ngram/package.nix
 delete mode 100644 pkgs/development/libraries/opengrm-ngram/default.nix

diff --git a/pkgs/by-name/op/opengrm-ngram/package.nix b/pkgs/by-name/op/opengrm-ngram/package.nix
new file mode 100644
index 000000000000..ec1b297da834
--- /dev/null
+++ b/pkgs/by-name/op/opengrm-ngram/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, autoreconfHook, fetchurl, openfst }:
+
+stdenv.mkDerivation rec {
+  pname = "opengrm-ngram";
+  version = "1.3.16";
+
+  src = fetchurl {
+    url = "http://www.openfst.org/twiki/pub/GRM/NGramDownload/ngram-${version}.tar.gz";
+    hash = "sha256-pcwP0VVW8H+0Y2Fsmh4WaH4whPPJlE3WyBI4VJfsES4=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [ openfst ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Library to make and modify n-gram language models encoded as weighted finite-state transducers";
+    homepage = "https://www.openfst.org/twiki/bin/view/GRM/NGramLibrary";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mic92 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/opengrm-ngram/default.nix b/pkgs/development/libraries/opengrm-ngram/default.nix
deleted file mode 100644
index ec1b297da834..000000000000
--- a/pkgs/development/libraries/opengrm-ngram/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, autoreconfHook, fetchurl, openfst }:
-
-stdenv.mkDerivation rec {
-  pname = "opengrm-ngram";
-  version = "1.3.16";
-
-  src = fetchurl {
-    url = "http://www.openfst.org/twiki/pub/GRM/NGramDownload/ngram-${version}.tar.gz";
-    hash = "sha256-pcwP0VVW8H+0Y2Fsmh4WaH4whPPJlE3WyBI4VJfsES4=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  buildInputs = [ openfst ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Library to make and modify n-gram language models encoded as weighted finite-state transducers";
-    homepage = "https://www.openfst.org/twiki/bin/view/GRM/NGramLibrary";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mic92 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39ac42ed0a76..f6017ccd5f7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41647,8 +41647,6 @@ with pkgs;
 
   houdini = callPackage ../applications/misc/houdini { };
 
-  opengrm-ngram = callPackage ../development/libraries/opengrm-ngram { };
-
   openring = callPackage ../applications/misc/openring { };
 
   openrisk = callPackage ../tools/security/openrisk { };
