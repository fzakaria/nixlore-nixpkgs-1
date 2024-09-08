From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lint fixes
Date: Sun, 08 Sep 2024 07:52:25 +0000
Message-ID: <340456.patch.9c0006b4e098@nixpkgs.nixlore.dev>
In-Reply-To: <340456@nixpkgs.nixlore.dev>
References: <340456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340456/commits/9c0006b4e098b848291361ac2781a73503ea7a18
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mecab-ko-dic/package.nix | 31 ++++++++++++++++
 pkgs/by-name/me/mecab-ko/package.nix     | 46 ++++++++++++++++++++++++
 pkgs/tools/text/mecab-ko-dic/default.nix | 30 ----------------
 pkgs/tools/text/mecab-ko/default.nix     | 39 --------------------
 pkgs/top-level/all-packages.nix          |  4 +--
 5 files changed, 79 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/me/mecab-ko-dic/package.nix
 create mode 100644 pkgs/by-name/me/mecab-ko/package.nix
 delete mode 100644 pkgs/tools/text/mecab-ko-dic/default.nix
 delete mode 100644 pkgs/tools/text/mecab-ko/default.nix

diff --git a/pkgs/by-name/me/mecab-ko-dic/package.nix b/pkgs/by-name/me/mecab-ko-dic/package.nix
new file mode 100644
index 000000000000..3fe9ba5546bb
--- /dev/null
+++ b/pkgs/by-name/me/mecab-ko-dic/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  fetchurl,
+  mecab,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  name = "mecab-ko-dic";
+  version = "2.1.1-20180720";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/eunjeon/mecab-ko-dic/downloads/mecab-ko-dic-${version}.tar.gz";
+    hash = "sha256-/WLT1tj6hRRVKAZfq61NfLIPayIB5xvkCBpOlwGlszA=";
+  };
+
+  buildInputs = [ mecab ];
+
+  configureFlags = [
+    "--with-charset=utf8"
+    "--with-dicdir=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    description = "Dictionary files for Mecab-ko (a morphological analyis system)";
+    homepage = "https://bitbucket.org/eunjeon/mecab-ko-dic";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ samdroid-apps ];
+  };
+}
diff --git a/pkgs/by-name/me/mecab-ko/package.nix b/pkgs/by-name/me/mecab-ko/package.nix
new file mode 100644
index 000000000000..cc88f4de9b80
--- /dev/null
+++ b/pkgs/by-name/me/mecab-ko/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  fetchFromBitbucket,
+  mecab-ko-dic,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  name = "mecab-ko";
+  version = "0.9.2";
+
+  src = (
+    fetchFromBitbucket {
+      owner = "eunjeon";
+      repo = "mecab-ko";
+      rev = "release-${version}";
+      hash = "sha256-vZ7qQi/k5OXlaFSasKNF+I6VrWjvmqbq+A1tDFSww0w=";
+    }
+  );
+
+  postInstall = ''
+    mkdir -p $out/lib/mecab/dic
+    ln -s ${mecab-ko-dic} $out/lib/mecab/dic/mecab-ko-dic
+  '';
+
+  configureFlags = [ "--with-charset=utf8" ];
+
+  # mecab-ko uses several features that have been removed in C++17.
+  # Force the language mode to C++14, so that it can compile.
+  makeFlags = [ "CXXFLAGS=-std=c++14" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A Korean morphological analyzer";
+    homepage = "https://bitbucket.org/eunjeon/mecab-ko";
+    license = with licenses; [
+      gpl2Only
+      lgpl21Only
+      bsd3
+    ];
+    platforms = platforms.unix;
+    mainProgram = "mecab";
+    maintainers = with maintainers; [ samdroid-apps ];
+  };
+}
diff --git a/pkgs/tools/text/mecab-ko-dic/default.nix b/pkgs/tools/text/mecab-ko-dic/default.nix
deleted file mode 100644
index 7974324367e8..000000000000
--- a/pkgs/tools/text/mecab-ko-dic/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv
-, fetchurl
-, mecab
-, lib
-}:
-
-stdenv.mkDerivation rec {
-  name = "mecab-ko-dic";
-  version = "2.1.1-20180720";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/eunjeon/mecab-ko-dic/downloads/mecab-ko-dic-${version}.tar.gz";
-    hash = "sha256-/WLT1tj6hRRVKAZfq61NfLIPayIB5xvkCBpOlwGlszA=";
-  };
-
-  buildInputs = [ mecab ];
-
-  configureFlags = [
-    "--with-charset=utf8"
-    "--with-dicdir=${placeholder "out"}"
-  ];
-
-  meta = with lib; {
-    description = "Dictionary files for Mecab-ko (a morphological analyis system)";
-    homepage = "https://bitbucket.org/eunjeon/mecab-ko-dic";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ samdroid-apps ];
-  };
-}
diff --git a/pkgs/tools/text/mecab-ko/default.nix b/pkgs/tools/text/mecab-ko/default.nix
deleted file mode 100644
index 464a5e769169..000000000000
--- a/pkgs/tools/text/mecab-ko/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv
-, fetchFromBitbucket
-, mecab-ko-dic
-, lib
-}:
-
-stdenv.mkDerivation rec {
-  name = "mecab-ko";
-  version = "0.9.2";
-
-  src = (fetchFromBitbucket {
-    owner = "eunjeon";
-    repo = "mecab-ko";
-    rev = "release-${version}";
-    hash = "sha256-vZ7qQi/k5OXlaFSasKNF+I6VrWjvmqbq+A1tDFSww0w=";
-  });
-
-  postInstall = ''
-    mkdir -p $out/lib/mecab/dic
-    ln -s ${mecab-ko-dic} $out/lib/mecab/dic/mecab-ko-dic
-  '';
-
-  configureFlags = [ "--with-charset=utf8" ];
-
-  # mecab-ko uses several features that have been removed in C++17.
-  # Force the language mode to C++14, so that it can compile.
-  makeFlags = [ "CXXFLAGS=-std=c++14" ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "A Korean morphological analyzer";
-    homepage = "https://bitbucket.org/eunjeon/mecab-ko";
-    license = with licenses; [ gpl2Only lgpl21Only bsd3 ];
-    platforms = platforms.unix;
-    mainProgram = "mecab";
-    maintainers = with maintainers; [ samdroid-apps ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fe082951ec0..261cffab4c6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10192,9 +10192,9 @@ with pkgs;
       };
     };
 
-  mecab-ko-dic = callPackage ../tools/text/mecab-ko-dic { };
+  mecab-ko-dic = callPackage ../by-name/me/mecab-ko-dic/package.nix { };
 
-  mecab-ko = callPackage ../tools/text/mecab-ko { };
+  mecab-ko = callPackage ../by-name/me/mecab-ko/package.nix { };
 
   mediawiki = callPackage ../servers/web-apps/mediawiki { };
 
