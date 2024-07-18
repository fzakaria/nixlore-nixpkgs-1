From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scala: add latest version, simplify packaging
Date: Thu, 18 Jul 2024 15:40:05 +0000
Message-ID: <328206.patch.4bb44b6e8c7e@nixpkgs.nixlore.dev>
In-Reply-To: <328206@nixpkgs.nixlore.dev>
References: <328206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328206/commits/4bb44b6e8c7e094db72d18b985a596a95ea38dd4
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Scala 2 and Scala 3 packaging being separate is an artefact of
the times Dotty was still experimental and it was unclear Dotty
would become Scala 3. The Scala 2 and 3 packaging has since
diverged for no good reason, this merges them back together again.

This effectively also reverts #33330. I think that is reasonable
to keep the package simpler, especially given `nix-env` has been
all but replaced by `nix-shell` nowadays, and dotty has graduated.

It probably doesn't make much sense to keep so many Scala versions,
but it's nice to have at least the latest and LTS ones, and with
this consolidation it's not a huge maintenance burden.
---
 pkgs/by-name/is/isabelle/package.nix         |   4 +-
 pkgs/development/compilers/scala/2.x.nix     | 119 --------------
 pkgs/development/compilers/scala/bare.nix    |  42 -----
 pkgs/development/compilers/scala/default.nix | 162 +++++++++++++++++--
 pkgs/top-level/aliases.nix                   |   3 +-
 pkgs/top-level/all-packages.nix              |  20 ++-
 6 files changed, 164 insertions(+), 186 deletions(-)
 delete mode 100644 pkgs/development/compilers/scala/2.x.nix
 delete mode 100644 pkgs/development/compilers/scala/bare.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 3adf58f467a3..7a6a3cf507a3 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -4,7 +4,7 @@
 , coreutils
 , nettools
 , java
-, scala_3
+, scala
 , polyml
 , veriT
 , vampire
@@ -173,7 +173,7 @@ in stdenv.mkDerivation (finalAttrs: rec {
       ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
     done
     echo "Building isabelle setup"
-    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/lib/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/lib/scala3-compiler_3-${scala_3.version}.jar" "''${ARGS[@]}"
+    javac -d "$TARGET_DIR" -classpath "${scala}/lib/scala3-interfaces-${scala.version}.jar:${scala}/lib/scala3-compiler_3-${scala.version}.jar" "''${ARGS[@]}"
     jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
     rm -rf "$TARGET_DIR/isabelle"
 
diff --git a/pkgs/development/compilers/scala/2.x.nix b/pkgs/development/compilers/scala/2.x.nix
deleted file mode 100644
index d79e946ec7de..000000000000
--- a/pkgs/development/compilers/scala/2.x.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{ stdenv, lib, fetchurl, makeWrapper, jre, gnugrep, coreutils, writeScript
-, common-updater-scripts, git, gnused, nix, nixfmt-classic, majorVersion }:
-
-let
-  repo = "git@github.com:scala/scala.git";
-
-  versionMap = {
-    "2.10" = {
-      version = "2.10.7";
-      sha256 = "koMRmRb2u3cU4HaihAzPItWIGbNVIo7RWRrm92kp8RE=";
-      pname = "scala_2_10";
-    };
-
-    "2.11" = {
-      version = "2.11.12";
-      sha256 = "sR19M2mcpPYLw7K2hY/ZU+PeK4UiyUP0zaS2dDFhlqg=";
-      pname = "scala_2_11";
-    };
-
-    "2.12" = {
-      version = "2.12.18";
-      sha256 = "naIJCET+YPrbXln39F9aU3DBdnjcn7PYMmhDxETOA5g=";
-      pname = "scala_2_12";
-    };
-
-    "2.13" = {
-      version = "2.13.12";
-      sha256 = "r+fm+1njyIRX6Z9wGHMOUvuifI0V49cVT3KWggbKhxk=";
-      pname = "scala_2_13";
-    };
-  };
-
-in with versionMap.${majorVersion};
-
-stdenv.mkDerivation rec {
-  inherit version;
-
-  name = "scala-${version}";
-
-  src = fetchurl {
-    inherit sha256;
-    url = "https://www.scala-lang.org/files/archive/scala-${version}.tgz";
-  };
-
-  propagatedBuildInputs = [ jre ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    rm bin/*.bat
-    mv * $out
-    # put docs in correct subdirectory
-    mkdir -p $out/share/doc
-    mv $out/doc $out/share/doc/${name}
-    mv $out/man $out/share/man
-    for p in $(ls $out/bin/) ; do
-        wrapProgram $out/bin/$p \
-          --prefix PATH ":" ${coreutils}/bin \
-          --prefix PATH ":" ${gnugrep}/bin \
-          --prefix PATH ":" ${jre}/bin \
-          --set JAVA_HOME ${jre}
-    done
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/scalac -version 2>&1 | grep '^Scala compiler version ${version}'
-
-    echo 'println("foo"*3)' | $out/bin/scala 2>/dev/null | grep "foofoofoo"
-  '';
-
-  passthru = {
-    updateScript = writeScript "update.sh" ''
-      #!${stdenv.shell}
-      set -o errexit
-      PATH=${
-        lib.makeBinPath [
-          common-updater-scripts
-          coreutils
-          git
-          gnused
-          nix
-          nixfmt-classic
-        ]
-      }
-      versionSelect='v${lib.versions.major version}.${lib.versions.minor version}.*'
-      oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
-      latestTag="$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs --sort='version:refname' --tags ${repo} "$versionSelect" | tail --lines=1 | cut --delimiter='/' --fields=3 | sed 's|^v||g')"
-      if [ "$oldVersion" != "$latestTag" ]; then
-        nixpkgs="$(git rev-parse --show-toplevel)"
-        default_nix="$nixpkgs/pkgs/development/compilers/scala/2.x.nix"
-        update-source-version ${pname} "$latestTag" --version-key=version --print-changes
-        nixfmt "$default_nix"
-      else
-        echo "${pname} is already up-to-date"
-      fi
-    '';
-  };
-
-  meta = with lib; {
-    description = "General purpose programming language";
-    longDescription = ''
-      Scala is a general purpose programming language designed to express
-      common programming patterns in a concise, elegant, and type-safe way.
-      It smoothly integrates features of object-oriented and functional
-      languages, enabling Java and other programmers to be more productive.
-      Code sizes are typically reduced by a factor of two to three when
-      compared to an equivalent Java application.
-    '';
-    homepage = "https://www.scala-lang.org/";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-    branch = versions.majorMinor version;
-    maintainers = with maintainers; [ nequissimus kashw2 ];
-  };
-}
diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
deleted file mode 100644
index bbbb573f2f5a..000000000000
--- a/pkgs/development/compilers/scala/bare.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, stdenv, fetchurl, makeWrapper, jre, ncurses }:
-
-stdenv.mkDerivation rec {
-  version = "3.3.3";
-  pname = "scala-bare";
-
-  src = fetchurl {
-    url = "https://github.com/lampepfl/dotty/releases/download/${version}/scala3-${version}.tar.gz";
-    hash = "sha256-61lAETEvqkEqr5pbDltFkh+Qvp+EnCDilXN9X67NFNE=";
-  };
-
-  propagatedBuildInputs = [ jre ncurses.dev ] ;
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out
-    mv * $out
-  '';
-
-  # Use preFixup instead of fixupPhase
-  # because we want the default fixupPhase as well
-  preFixup = ''
-        bin_files=$(find $out/bin -type f ! -name common)
-        for f in $bin_files ; do
-          wrapProgram $f --set JAVA_HOME ${jre} --prefix PATH : '${ncurses.dev}/bin'
-        done
-  '';
-
-  meta = with lib; {
-    description = "Research platform for new language concepts and compiler technologies for Scala";
-    longDescription = ''
-       Dotty is a platform to try out new language concepts and compiler technologies for Scala.
-       The focus is mainly on simplification. We remove extraneous syntax (e.g. no XML literals),
-       and try to boil down Scala’s types into a smaller set of more fundamental constructs.
-       The theory behind these constructs is researched in DOT, a calculus for dependent object types.
-    '';
-    homepage = "http://dotty.epfl.ch/";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ karolchmist virusdave kashw2 ];
-  };
-}
diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index 2ad68ffec3b3..c5191c58dc19 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -1,24 +1,156 @@
-{ stdenv, fetchurl, makeWrapper, jre, callPackage }:
+{ stdenv, lib, fetchurl, makeWrapper, jre, gnugrep, coreutils, writeScript
+, common-updater-scripts, git, gnused, nix, nixfmt-classic, majorVersion
+, ncurses
+}:
 
 let
-  bare = callPackage ./bare.nix {
-    inherit stdenv fetchurl makeWrapper jre;
+  repo = "git@github.com:scala/scala.git";
+
+  versionMap = {
+    "2.10" = {
+      version = "2.10.7";
+      sha256 = "koMRmRb2u3cU4HaihAzPItWIGbNVIo7RWRrm92kp8RE=";
+      pname = "scala_2_10";
+    };
+
+    "2.11" = {
+      version = "2.11.12";
+      sha256 = "sR19M2mcpPYLw7K2hY/ZU+PeK4UiyUP0zaS2dDFhlqg=";
+      pname = "scala_2_11";
+    };
+
+    "2.12" = {
+      version = "2.12.18";
+      sha256 = "naIJCET+YPrbXln39F9aU3DBdnjcn7PYMmhDxETOA5g=";
+      pname = "scala_2_12";
+    };
+
+    "2.13" = {
+      version = "2.13.12";
+      sha256 = "r+fm+1njyIRX6Z9wGHMOUvuifI0V49cVT3KWggbKhxk=";
+      pname = "scala_2_13";
+    };
+
+    "3.3" = {
+      version = "3.3.3";
+      sha256 = "61lAETEvqkEqr5pbDltFkh+Qvp+EnCDilXN9X67NFNE=";
+      pname = "scala_3_3";
+    };
+
+    "3.4" = {
+      version = "3.4.2";
+      sha256 = "JEfwlRJsZTKk0DAIlsh+U1Dozm4UQXwVeLSkNIGHMEs=";
+      pname = "scala_3_4";
+    };
   };
-in
 
-stdenv.mkDerivation {
-  pname = "scala";
-  inherit (bare) version;
+in with versionMap.${majorVersion};
+
+stdenv.mkDerivation rec {
+  inherit version;
+
+  name = "scala-${version}";
+
+  src = fetchurl {
+    inherit sha256;
+    url =
+      if (lib.strings.hasPrefix "2" majorVersion) then
+        "https://www.scala-lang.org/files/archive/scala-${version}.tgz"
+      else
+        "https://github.com/scala/scala3/releases/download/${version}/scala3-${version}.tar.gz";
+
+  };
 
-  dontUnpack = true;
+  propagatedBuildInputs = [ jre ] ++
+    lib.optional (lib.strings.hasPrefix "3" majorVersion) ncurses.dev;
+
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    ln -s ${bare}/bin/scalac $out/bin/scalac
-    ln -s ${bare}/bin/scaladoc $out/bin/scaladoc
-    ln -s ${bare}/bin/scala $out/bin/scala
-    ln -s ${bare}/bin/common $out/bin/common
+    runHook preInstall
+    mkdir -p $out
+    rm bin/*.bat
+    mv * $out
+    if [ -d $out/doc ]; then
+      # put docs in correct subdirectory
+      mkdir -p $out/share/doc
+      mv $out/doc $out/share/doc/${name}
+    fi
+    if [ -d $out/man ]; then
+      mv $out/man $out/share/man
+    fi
+    runHook postInstall
+  '';
+
+  # Use preFixup instead of fixupPhase
+  # because we want the default fixupPhase as well
+  preFixup = ''
+        bin_files=$(find $out/bin -type f ! -name common ! -name common-shared)
+        for f in $bin_files ; do
+          wrapProgram $f \
+            --set JAVA_HOME ${jre} \
+            ${ if (lib.strings.hasPrefix "2" majorVersion) then
+                "--prefix PATH : ${coreutils}/bin " +
+                "--prefix PATH : ${gnugrep}/bin " +
+                "--prefix PATH : ${jre}/bin"
+               else
+                "--prefix PATH : '${ncurses.dev}/bin'"
+             }
+        done
+  '';
+
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/scalac -version 2>&1 | grep '^Scala compiler version ${version}'
+
+    ${ lib.strings.optionalString (lib.strings.hasPrefix "2" majorVersion)
+         "echo 'println(\"foo\"*3)' | $out/bin/scala 2>/dev/null | grep \"foofoofoo\""
+     }
   '';
 
-  inherit (bare) meta;
-} // { inherit bare; }
+  passthru = {
+    updateScript = writeScript "update.sh" ''
+      #!${stdenv.shell}
+      set -o errexit
+      PATH=${
+        lib.makeBinPath [
+          common-updater-scripts
+          coreutils
+          git
+          gnused
+          nix
+          nixfmt-classic
+        ]
+      }
+      versionSelect='v${lib.versions.major version}.${lib.versions.minor version}.*'
+      oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
+      latestTag="$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs --sort='version:refname' --tags ${repo} "$versionSelect" | tail --lines=1 | cut --delimiter='/' --fields=3 | sed 's|^v||g')"
+      if [ "$oldVersion" != "$latestTag" ]; then
+        nixpkgs="$(git rev-parse --show-toplevel)"
+        default_nix="$nixpkgs/pkgs/development/compilers/scala/2.x.nix"
+        update-source-version ${pname} "$latestTag" --version-key=version --print-changes
+        nixfmt "$default_nix"
+      else
+        echo "${pname} is already up-to-date"
+      fi
+    '';
+  };
+
+  meta = with lib; {
+    description = "General purpose programming language";
+    longDescription = ''
+      Scala is a general purpose programming language designed to express
+      common programming patterns in a concise, elegant, and type-safe way.
+      It smoothly integrates features of object-oriented and functional
+      languages, enabling Java and other programmers to be more productive.
+      Code sizes are typically reduced by a factor of two to three when
+      compared to an equivalent Java application.
+    '';
+    homepage = "https://www.scala-lang.org/";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    branch = versions.majorMinor version;
+    maintainers = with maintainers; [ nequissimus kashw2 karolchmist virusdave ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4402b1be133c..03ff1dbaaeb8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -305,7 +305,7 @@ mapAliases ({
   dolphinEmu = dolphin-emu; # Added 2021-11-10
   dolphinEmuMaster = dolphin-emu-beta; # Added 2021-11-10
   dot-http = throw "'dot-http' has been removed: abandoned by upstream. Use hurl instead."; # Added 2023-01-16
-  dotty = scala_3; # Added 2023-08-20
+  dotty = scala-latest; # Added 2023-08-20
   dotnet-netcore = dotnet-runtime; # Added 2021-10-07
   dotnet-sdk_2 = dotnetCorePackages.sdk_2_1; # Added 2020-01-19
   dotnet-sdk_3 = dotnetCorePackages.sdk_3_1; # Added 2020-01-19
@@ -1248,6 +1248,7 @@ mapAliases ({
   s2n = s2n-tls; # Added 2021-03-03
   sandboxfs = throw "'sandboxfs' has been removed due to being unmaintained, consider using linux namespaces for sandboxing instead"; # Added 2024-06-06
   sane-backends-git = sane-backends; # Added 2021-02-19
+  scala_3 = scala-latest; # Added 2024-07-18
   scantailor = scantailor-advanced; # Added 2022-05-26
   schildichat-web = throw ''
     schildichat has been removed as it is severely lacking behind the Element upstream and does not receive regular security fixes.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e74e5060f2e7..eec7be032111 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16600,13 +16600,19 @@ with pkgs;
 
   roswell = callPackage ../development/tools/roswell { };
 
-  scala_2_10 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.10"; jre = jdk8; };
-  scala_2_11 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.11"; jre = jdk8; };
-  scala_2_12 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.12"; };
-  scala_2_13 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.13"; };
-  scala_3 = callPackage ../development/compilers/scala { };
-
-  scala = scala_3;
+  scala_2_10 = callPackage ../development/compilers/scala { majorVersion = "2.10"; jre = jdk8; };
+  scala_2_11 = callPackage ../development/compilers/scala { majorVersion = "2.11"; jre = jdk8; };
+  scala_2_12 = callPackage ../development/compilers/scala { majorVersion = "2.12"; };
+  scala_2_13 = callPackage ../development/compilers/scala { majorVersion = "2.13"; };
+  scala_3_3 = callPackage ../development/compilers/scala { majorVersion = "3.3"; };
+  scala_3_4 = callPackage ../development/compilers/scala { majorVersion = "3.4"; };
+
+  # Recommended for libraries
+  scala-lts = scala_3_3;
+  # Recommended for applications
+  scala-latest = scala_3_4;
+
+  scala = scala-latest;
   scala-runners = callPackage ../development/compilers/scala-runners {
     coursier = coursier.override { jre = jdk8; };
   };
