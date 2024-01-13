From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openfst: migrate to by-name
Date: Sat, 13 Jan 2024 05:34:12 +0000
Message-ID: <280667.patch.99c921501a06@nixpkgs.nixlore.dev>
In-Reply-To: <280667@nixpkgs.nixlore.dev>
References: <280667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280667/commits/99c921501a06976ec938cecc8135636d6c6b276d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfst/package.nix           | 40 +++++++++++++++++++
 .../development/libraries/openfst/default.nix | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/op/openfst/package.nix
 delete mode 100644 pkgs/development/libraries/openfst/default.nix

diff --git a/pkgs/by-name/op/openfst/package.nix b/pkgs/by-name/op/openfst/package.nix
new file mode 100644
index 000000000000..318a4107a813
--- /dev/null
+++ b/pkgs/by-name/op/openfst/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "openfst";
+  version = "1.8.3";
+
+  src = fetchurl {
+    url = "http://www.openfst.org/twiki/pub/FST/FstDownload/${pname}-${version}.tar.gz";
+    hash = "sha256-B3cUFZ1c8+OKgLbGZW08zCyLi2xQu0G7ZcX+wQeWv1M=";
+  };
+
+  configureFlags = [
+    "--enable-compact-fsts"
+    "--enable-compress"
+    "--enable-const-fsts"
+    "--enable-far"
+    "--enable-linear-fsts"
+    "--enable-lookahead-fsts"
+    "--enable-mpdt"
+    "--enable-ngram-fsts"
+    "--enable-pdt"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = with lib; {
+    description = "Library for working with finite-state transducers";
+    longDescription = ''
+      Library for constructing, combining, optimizing, and searching weighted finite-state transducers (FSTs).
+      FSTs have key applications in speech recognition and synthesis, machine translation, optical character recognition,
+      pattern matching, string processing, machine learning, information extraction and retrieval among others
+    '';
+    homepage = "https://www.openfst.org/twiki/bin/view/FST/WebHome";
+    license = licenses.asl20;
+    maintainers = [ maintainers.dfordivam ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
deleted file mode 100644
index 318a4107a813..000000000000
--- a/pkgs/development/libraries/openfst/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchurl, autoreconfHook }:
-
-stdenv.mkDerivation rec {
-  pname = "openfst";
-  version = "1.8.3";
-
-  src = fetchurl {
-    url = "http://www.openfst.org/twiki/pub/FST/FstDownload/${pname}-${version}.tar.gz";
-    hash = "sha256-B3cUFZ1c8+OKgLbGZW08zCyLi2xQu0G7ZcX+wQeWv1M=";
-  };
-
-  configureFlags = [
-    "--enable-compact-fsts"
-    "--enable-compress"
-    "--enable-const-fsts"
-    "--enable-far"
-    "--enable-linear-fsts"
-    "--enable-lookahead-fsts"
-    "--enable-mpdt"
-    "--enable-ngram-fsts"
-    "--enable-pdt"
-  ];
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  meta = with lib; {
-    description = "Library for working with finite-state transducers";
-    longDescription = ''
-      Library for constructing, combining, optimizing, and searching weighted finite-state transducers (FSTs).
-      FSTs have key applications in speech recognition and synthesis, machine translation, optical character recognition,
-      pattern matching, string processing, machine learning, information extraction and retrieval among others
-    '';
-    homepage = "https://www.openfst.org/twiki/bin/view/FST/WebHome";
-    license = licenses.asl20;
-    maintainers = [ maintainers.dfordivam ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22833f1199d0..39ac42ed0a76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41647,8 +41647,6 @@ with pkgs;
 
   houdini = callPackage ../applications/misc/houdini { };
 
-  openfst = callPackage ../development/libraries/openfst { };
-
   opengrm-ngram = callPackage ../development/libraries/opengrm-ngram { };
 
   openring = callPackage ../applications/misc/openring { };
