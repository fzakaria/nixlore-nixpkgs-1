From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] ape: move to by-name
Date: Thu, 21 Nov 2024 07:28:35 +0000
Message-ID: <357786.patch.39cd1f343968@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/39cd1f3439682a03e12cbb10731258ab7d6ae511
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/apeclex.nix |  8 -----
 pkgs/applications/misc/ape/clex.nix    | 25 --------------
 pkgs/applications/misc/ape/default.nix | 47 --------------------------
 pkgs/by-name/ap/ape/apeclex.nix        |  8 +++++
 pkgs/by-name/ap/ape/clex.nix           | 25 ++++++++++++++
 pkgs/by-name/ap/ape/package.nix        | 47 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  1 -
 7 files changed, 80 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/misc/ape/apeclex.nix
 delete mode 100644 pkgs/applications/misc/ape/clex.nix
 delete mode 100644 pkgs/applications/misc/ape/default.nix
 create mode 100644 pkgs/by-name/ap/ape/apeclex.nix
 create mode 100644 pkgs/by-name/ap/ape/clex.nix
 create mode 100644 pkgs/by-name/ap/ape/package.nix

diff --git a/pkgs/applications/misc/ape/apeclex.nix b/pkgs/applications/misc/ape/apeclex.nix
deleted file mode 100644
index 7f0523270f28..000000000000
--- a/pkgs/applications/misc/ape/apeclex.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ lib, attemptoClex, callPackage }:
-
-callPackage ./. {
-  pname = "ape-clex";
-  lexiconPath = "${attemptoClex}/clex_lexicon.pl";
-  description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";
-  license = with lib.licenses; [ lgpl3 gpl3 ];
-}
diff --git a/pkgs/applications/misc/ape/clex.nix b/pkgs/applications/misc/ape/clex.nix
deleted file mode 100644
index a98695dab682..000000000000
--- a/pkgs/applications/misc/ape/clex.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "attempto-clex";
-  version = "5133afe";
-
-  src = fetchFromGitHub {
-     owner = "Attempto";
-     repo = "Clex";
-     rev = version;
-     sha256 = "0p9s64g1jic213bwm6347jqckszgnni9szrrz31qjgaf32kf7nkp";
-  };
-
-  installPhase = ''
-    mkdir -p $out
-    cp clex_lexicon.pl $out
-  '';
-
-  meta = with lib; {
-    description = "Large lexicon for APE (~100,000 entries)";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ yrashk ];
-  };
-}
diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
deleted file mode 100644
index 598ad82c1e35..000000000000
--- a/pkgs/applications/misc/ape/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib, stdenv, swi-prolog, makeWrapper,
-  fetchFromGitHub,
-  lexiconPath ? "prolog/lexicon/clex_lexicon.pl",
-  pname ? "ape",
-  description ? "Parser for Attempto Controlled English (ACE)",
-  license ? lib.licenses.lgpl3
-}:
-
-stdenv.mkDerivation rec {
-  inherit pname;
-  version = "2019-08-10";
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ swi-prolog ];
-
-  src = fetchFromGitHub {
-     owner = "Attempto";
-     repo = "APE";
-     rev = "113b81621262d7a395779465cb09397183e6f74c";
-     sha256 = "0xyvna2fbr18hi5yvm0zwh77q02dfna1g4g53z9mn2rmlfn2mhjh";
-  };
-
-  patchPhase = ''
-    # We move the file first to avoid "same file" error in the default case
-    cp ${lexiconPath} new_lexicon.pl
-    rm prolog/lexicon/clex_lexicon.pl
-    cp new_lexicon.pl prolog/lexicon/clex_lexicon.pl
-  '';
-
-  buildPhase = ''
-    make SHELL=${stdenv.shell} build
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ape.exe $out
-    makeWrapper $out/ape.exe $out/bin/ape --add-flags ace
-  '';
-
-  meta = with lib; {
-    description = description;
-    license = license;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ yrashk ];
-    mainProgram = "ape";
-  };
-}
diff --git a/pkgs/by-name/ap/ape/apeclex.nix b/pkgs/by-name/ap/ape/apeclex.nix
new file mode 100644
index 000000000000..7f0523270f28
--- /dev/null
+++ b/pkgs/by-name/ap/ape/apeclex.nix
@@ -0,0 +1,8 @@
+{ lib, attemptoClex, callPackage }:
+
+callPackage ./. {
+  pname = "ape-clex";
+  lexiconPath = "${attemptoClex}/clex_lexicon.pl";
+  description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";
+  license = with lib.licenses; [ lgpl3 gpl3 ];
+}
diff --git a/pkgs/by-name/ap/ape/clex.nix b/pkgs/by-name/ap/ape/clex.nix
new file mode 100644
index 000000000000..a98695dab682
--- /dev/null
+++ b/pkgs/by-name/ap/ape/clex.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "attempto-clex";
+  version = "5133afe";
+
+  src = fetchFromGitHub {
+     owner = "Attempto";
+     repo = "Clex";
+     rev = version;
+     sha256 = "0p9s64g1jic213bwm6347jqckszgnni9szrrz31qjgaf32kf7nkp";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    cp clex_lexicon.pl $out
+  '';
+
+  meta = with lib; {
+    description = "Large lexicon for APE (~100,000 entries)";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ yrashk ];
+  };
+}
diff --git a/pkgs/by-name/ap/ape/package.nix b/pkgs/by-name/ap/ape/package.nix
new file mode 100644
index 000000000000..598ad82c1e35
--- /dev/null
+++ b/pkgs/by-name/ap/ape/package.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, swi-prolog, makeWrapper,
+  fetchFromGitHub,
+  lexiconPath ? "prolog/lexicon/clex_lexicon.pl",
+  pname ? "ape",
+  description ? "Parser for Attempto Controlled English (ACE)",
+  license ? lib.licenses.lgpl3
+}:
+
+stdenv.mkDerivation rec {
+  inherit pname;
+  version = "2019-08-10";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ swi-prolog ];
+
+  src = fetchFromGitHub {
+     owner = "Attempto";
+     repo = "APE";
+     rev = "113b81621262d7a395779465cb09397183e6f74c";
+     sha256 = "0xyvna2fbr18hi5yvm0zwh77q02dfna1g4g53z9mn2rmlfn2mhjh";
+  };
+
+  patchPhase = ''
+    # We move the file first to avoid "same file" error in the default case
+    cp ${lexiconPath} new_lexicon.pl
+    rm prolog/lexicon/clex_lexicon.pl
+    cp new_lexicon.pl prolog/lexicon/clex_lexicon.pl
+  '';
+
+  buildPhase = ''
+    make SHELL=${stdenv.shell} build
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ape.exe $out
+    makeWrapper $out/ape.exe $out/bin/ape --add-flags ace
+  '';
+
+  meta = with lib; {
+    description = description;
+    license = license;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ yrashk ];
+    mainProgram = "ape";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 820e2eea4bcc..02142842323b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19060,7 +19060,6 @@ with pkgs;
 
   xml2rfc = with python3Packages; toPythonApplication xml2rfc;
 
-  ape = callPackage ../applications/misc/ape { };
   attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
 
