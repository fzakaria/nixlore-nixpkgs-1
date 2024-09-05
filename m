From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonDocs: regenerate
Date: Thu, 05 Sep 2024 20:38:44 +0000
Message-ID: <339906.patch.0dea7b8cea56@nixpkgs.nixlore.dev>
In-Reply-To: <339906@nixpkgs.nixlore.dev>
References: <339906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339906/commits/0dea7b8cea5663d0fe27dc61bf96122243582361
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/docs/2.7-html.nix          |  2 +-
 .../python/cpython/docs/2.7-pdf-a4.nix        |  2 +-
 .../python/cpython/docs/2.7-pdf-letter.nix    |  2 +-
 .../python/cpython/docs/2.7-text.nix          |  2 +-
 .../python/cpython/docs/3.10-html.nix         | 20 ----------
 .../python/cpython/docs/3.10-pdf-a4.nix       | 20 ----------
 .../python/cpython/docs/3.10-pdf-letter.nix   | 20 ----------
 .../python/cpython/docs/3.10-texinfo.nix      | 20 ----------
 .../python/cpython/docs/3.10-text.nix         | 20 ----------
 .../python/cpython/docs/3.12-html.nix         | 20 ++++++++++
 .../python/cpython/docs/3.12-pdf-a4.nix       | 20 ++++++++++
 .../python/cpython/docs/3.12-pdf-letter.nix   | 20 ++++++++++
 .../python/cpython/docs/3.12-texinfo.nix      | 20 ++++++++++
 .../python/cpython/docs/3.12-text.nix         | 20 ++++++++++
 .../python/cpython/docs/default.nix           | 38 +++++--------------
 15 files changed, 114 insertions(+), 132 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.10-html.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.10-pdf-letter.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.10-texinfo.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.10-text.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.12-html.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.12-pdf-a4.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.12-pdf-letter.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.12-texinfo.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.12-text.nix

diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
index ab712cb734ea..472e1f984a16 100644
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
@@ -1,6 +1,6 @@
 # This file was generated and will be overwritten by ./generate.sh
 
-{ stdenv, lib, fetchurl }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation {
   pname = "python27-docs-html";
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix
index 0ae044db37c9..ce5c11d96fd7 100644
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-a4.nix
@@ -1,6 +1,6 @@
 # This file was generated and will be overwritten by ./generate.sh
 
-{ stdenv, lib, fetchurl }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation {
   pname = "python27-docs-pdf-a4";
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix
index 85593000d421..46cce6f43f86 100644
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/2.7-pdf-letter.nix
@@ -1,6 +1,6 @@
 # This file was generated and will be overwritten by ./generate.sh
 
-{ stdenv, lib, fetchurl }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation {
   pname = "python27-docs-pdf-letter";
diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix
index 24a22dd14675..6a3cc209d37c 100644
--- a/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/2.7-text.nix
@@ -1,6 +1,6 @@
 # This file was generated and will be overwritten by ./generate.sh
 
-{ stdenv, lib, fetchurl }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation {
   pname = "python27-docs-text";
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.10-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.10-html.nix
deleted file mode 100644
index 0cbe633c63b1..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.10-html.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, lib, fetchurl }:
-
-stdenv.mkDerivation {
-  pname = "python310-docs-html";
-  version = "3.10.7";
-
-  src = fetchurl {
-    url = "http://www.python.org/ftp/python/doc/3.10.7/python-3.10.7-docs-html.tar.bz2";
-    sha256 = "0j86z1vmaghzj5i4frvzyfb9qwsmm09g4f4ssx5w27cm30b8k0v1";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python310
-    cp -R ./ $out/share/doc/python310/html
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix
deleted file mode 100644
index bb98fdffb005..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, lib, fetchurl }:
-
-stdenv.mkDerivation {
-  pname = "python310-docs-pdf-a4";
-  version = "3.10.7";
-
-  src = fetchurl {
-    url = "http://www.python.org/ftp/python/doc/3.10.7/python-3.10.7-docs-pdf-a4.tar.bz2";
-    sha256 = "1gvi457dsj3ywwvxysp7idkk9ndngnby1dnfh1q8f5gv3kg4093r";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python310
-    cp -R ./ $out/share/doc/python310/pdf-a4
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-letter.nix b/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-letter.nix
deleted file mode 100644
index 8bd6298fe151..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-letter.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, lib, fetchurl }:
-
-stdenv.mkDerivation {
-  pname = "python310-docs-pdf-letter";
-  version = "3.10.7";
-
-  src = fetchurl {
-    url = "http://www.python.org/ftp/python/doc/3.10.7/python-3.10.7-docs-pdf-letter.tar.bz2";
-    sha256 = "0hzq5n6absqsh21jp6j5iaim9a1wq69d8lc2assldzb2zg4i75hr";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python310
-    cp -R ./ $out/share/doc/python310/pdf-letter
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.10-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.10-texinfo.nix
deleted file mode 100644
index 35664e17cd68..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.10-texinfo.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, lib, fetchurl }:
-
-stdenv.mkDerivation {
-  pname = "python310-docs-texinfo";
-  version = "3.10.7";
-
-  src = fetchurl {
-    url = "http://www.python.org/ftp/python/doc/3.10.7/python-3.10.7-docs-texinfo.tar.bz2";
-    sha256 = "0p0fifi84ijz4ng6krw7c1x965jhgysprkijblmlnax7x9rmqrdf";
-  };
-  installPhase = ''
-    mkdir -p $out/share/info
-    cp ./python.info $out/share/info
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.10-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.10-text.nix
deleted file mode 100644
index eec0bf140961..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.10-text.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, lib, fetchurl }:
-
-stdenv.mkDerivation {
-  pname = "python310-docs-text";
-  version = "3.10.7";
-
-  src = fetchurl {
-    url = "http://www.python.org/ftp/python/doc/3.10.7/python-3.10.7-docs-text.tar.bz2";
-    sha256 = "1zbmm2fvdjnl214y41yffyqw3ywfai5r5npc00n1wkfxsdp7gcc3";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python310
-    cp -R ./ $out/share/doc/python310/text
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.12-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.12-html.nix
new file mode 100644
index 000000000000..48e1d5842293
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.12-html.nix
@@ -0,0 +1,20 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  pname = "python312-docs-html";
+  version = "3.12.5";
+
+  src = fetchurl {
+    url = "http://www.python.org/ftp/python/doc/3.12.5/python-3.12.5-docs-html.tar.bz2";
+    sha256 = "1irn7rbzzdf7g91w43k38mbjwqrmx37gvjf5q7rqba9gjzjz967n";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python312
+    cp -R ./ $out/share/doc/python312/html
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.12-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/3.12-pdf-a4.nix
new file mode 100644
index 000000000000..f9237083aa49
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.12-pdf-a4.nix
@@ -0,0 +1,20 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  pname = "python312-docs-pdf-a4";
+  version = "3.12.5";
+
+  src = fetchurl {
+    url = "http://www.python.org/ftp/python/doc/3.12.5/python-3.12.5-docs-pdf-a4.tar.bz2";
+    sha256 = "0bnlr1kg5lghqrz88342hi2hlawpld6cff5mia6c0zl3blg1fbyq";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python312
+    cp -R ./ $out/share/doc/python312/pdf-a4
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.12-pdf-letter.nix b/pkgs/development/interpreters/python/cpython/docs/3.12-pdf-letter.nix
new file mode 100644
index 000000000000..a9db0d9ec3f0
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.12-pdf-letter.nix
@@ -0,0 +1,20 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  pname = "python312-docs-pdf-letter";
+  version = "3.12.5";
+
+  src = fetchurl {
+    url = "http://www.python.org/ftp/python/doc/3.12.5/python-3.12.5-docs-pdf-letter.tar.bz2";
+    sha256 = "1xp7zqjc6nkb38panc9jykhjsdvsznasfqgpzk0fn6mdq6mibvsd";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python312
+    cp -R ./ $out/share/doc/python312/pdf-letter
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.12-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.12-texinfo.nix
new file mode 100644
index 000000000000..4b5818588abd
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.12-texinfo.nix
@@ -0,0 +1,20 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  pname = "python312-docs-texinfo";
+  version = "3.12.5";
+
+  src = fetchurl {
+    url = "http://www.python.org/ftp/python/doc/3.12.5/python-3.12.5-docs-texinfo.tar.bz2";
+    sha256 = "14n6qap630gx5fan3rdmfxg3xz4isqjbpbakzfxbbwpynwrba9xc";
+  };
+  installPhase = ''
+    mkdir -p $out/share/info
+    cp ./python.info $out/share/info
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.12-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.12-text.nix
new file mode 100644
index 000000000000..4bf20207978f
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.12-text.nix
@@ -0,0 +1,20 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  pname = "python312-docs-text";
+  version = "3.12.5";
+
+  src = fetchurl {
+    url = "http://www.python.org/ftp/python/doc/3.12.5/python-3.12.5-docs-text.tar.bz2";
+    sha256 = "16j9kr566kyw60r9bc54i01naikjclbyxjsliv33sykniwlmm0rv";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python312
+    cp -R ./ $out/share/doc/python312/text
+  '';
+  meta = {
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/default.nix b/pkgs/development/interpreters/python/cpython/docs/default.nix
index b6324788054d..9b0d244b44fd 100644
--- a/pkgs/development/interpreters/python/cpython/docs/default.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/default.nix
@@ -1,47 +1,29 @@
-{ stdenv, fetchurl, lib }:
+{ callPackage }:
 
 let
 pythonDocs = {
   html = {
     recurseForDerivations = true;
-    python27 = import ./2.7-html.nix {
-      inherit stdenv fetchurl lib;
-    };
-    python310 = import ./3.10-html.nix {
-      inherit stdenv fetchurl lib;
-    };
+    python27 = callPackage ./2.7-html.nix { };
+    python312 = callPackage ./3.12-html.nix { };
   };
   pdf_a4 = {
     recurseForDerivations = true;
-    python27 = import ./2.7-pdf-a4.nix {
-      inherit stdenv fetchurl lib;
-    };
-    python310 = import ./3.10-pdf-a4.nix {
-      inherit stdenv fetchurl lib;
-    };
+    python27 = callPackage ./2.7-pdf-a4.nix { };
+    python312 = callPackage ./3.12-pdf-a4.nix { };
   };
   pdf_letter = {
     recurseForDerivations = true;
-    python27 = import ./2.7-pdf-letter.nix {
-      inherit stdenv fetchurl lib;
-    };
-    python310 = import ./3.10-pdf-letter.nix {
-      inherit stdenv fetchurl lib;
-    };
+    python27 = callPackage ./2.7-pdf-letter.nix { };
+    python312 = callPackage ./3.12-pdf-letter.nix { };
   };
   text = {
     recurseForDerivations = true;
-    python27 = import ./2.7-text.nix {
-      inherit stdenv fetchurl lib;
-    };
-    python310 = import ./3.10-text.nix {
-      inherit stdenv fetchurl lib;
-    };
+    python27 = callPackage ./2.7-text.nix { };
+    python312 = callPackage ./3.12-text.nix { };
   };
   texinfo = {
     recurseForDerivations = true;
-    python310 = import ./3.10-texinfo.nix {
-      inherit stdenv fetchurl lib;
-    };
+    python312 = callPackage ./3.12-texinfo.nix { };
   };
 }; in pythonDocs
