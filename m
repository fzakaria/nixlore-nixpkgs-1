From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mecab-ko: init
Date: Sun, 08 Sep 2024 07:52:24 +0000
Message-ID: <340456.patch.e4e4fe4dcf64@nixpkgs.nixlore.dev>
In-Reply-To: <340456@nixpkgs.nixlore.dev>
References: <340456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340456/commits/e4e4fe4dcf645ac180d84b778adbd6764a209c0b
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mecab-ko-dic/default.nix | 30 ++++++++++++++++++
 pkgs/tools/text/mecab-ko/default.nix     | 39 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +++
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/text/mecab-ko-dic/default.nix
 create mode 100644 pkgs/tools/text/mecab-ko/default.nix

diff --git a/pkgs/tools/text/mecab-ko-dic/default.nix b/pkgs/tools/text/mecab-ko-dic/default.nix
new file mode 100644
index 000000000000..7974324367e8
--- /dev/null
+++ b/pkgs/tools/text/mecab-ko-dic/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, fetchurl
+, mecab
+, lib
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
diff --git a/pkgs/tools/text/mecab-ko/default.nix b/pkgs/tools/text/mecab-ko/default.nix
new file mode 100644
index 000000000000..464a5e769169
--- /dev/null
+++ b/pkgs/tools/text/mecab-ko/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, fetchFromBitbucket
+, mecab-ko-dic
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  name = "mecab-ko";
+  version = "0.9.2";
+
+  src = (fetchFromBitbucket {
+    owner = "eunjeon";
+    repo = "mecab-ko";
+    rev = "release-${version}";
+    hash = "sha256-vZ7qQi/k5OXlaFSasKNF+I6VrWjvmqbq+A1tDFSww0w=";
+  });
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
+    license = with licenses; [ gpl2Only lgpl21Only bsd3 ];
+    platforms = platforms.unix;
+    mainProgram = "mecab";
+    maintainers = with maintainers; [ samdroid-apps ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7deff9c7b8c4..5fe082951ec0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10192,6 +10192,10 @@ with pkgs;
       };
     };
 
+  mecab-ko-dic = callPackage ../tools/text/mecab-ko-dic { };
+
+  mecab-ko = callPackage ../tools/text/mecab-ko { };
+
   mediawiki = callPackage ../servers/web-apps/mediawiki { };
 
   mediawriter = callPackage ../tools/system/mediawriter { };
