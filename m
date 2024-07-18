From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scala: use structure suggested by by-name/README.md
Date: Thu, 18 Jul 2024 15:40:06 +0000
Message-ID: <328206.patch.958173de0f24@nixpkgs.nixlore.dev>
In-Reply-To: <328206@nixpkgs.nixlore.dev>
References: <328206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328206/commits/958173de0f2499b91181989ed2fbb4a23420657e
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/default.nix | 162 ++-----------------
 pkgs/development/compilers/scala/package.nix | 156 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  13 +-
 3 files changed, 172 insertions(+), 159 deletions(-)
 create mode 100644 pkgs/development/compilers/scala/package.nix

diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index c5191c58dc19..5054a778ff6a 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -1,156 +1,12 @@
-{ stdenv, lib, fetchurl, makeWrapper, jre, gnugrep, coreutils, writeScript
-, common-updater-scripts, git, gnused, nix, nixfmt-classic, majorVersion
-, ncurses
+{ callPackage
+, jdk8
 }:
 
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
-
-    "3.3" = {
-      version = "3.3.3";
-      sha256 = "61lAETEvqkEqr5pbDltFkh+Qvp+EnCDilXN9X67NFNE=";
-      pname = "scala_3_3";
-    };
-
-    "3.4" = {
-      version = "3.4.2";
-      sha256 = "JEfwlRJsZTKk0DAIlsh+U1Dozm4UQXwVeLSkNIGHMEs=";
-      pname = "scala_3_4";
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
-    url =
-      if (lib.strings.hasPrefix "2" majorVersion) then
-        "https://www.scala-lang.org/files/archive/scala-${version}.tgz"
-      else
-        "https://github.com/scala/scala3/releases/download/${version}/scala3-${version}.tar.gz";
-
-  };
-
-  propagatedBuildInputs = [ jre ] ++
-    lib.optional (lib.strings.hasPrefix "3" majorVersion) ncurses.dev;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    rm bin/*.bat
-    mv * $out
-    if [ -d $out/doc ]; then
-      # put docs in correct subdirectory
-      mkdir -p $out/share/doc
-      mv $out/doc $out/share/doc/${name}
-    fi
-    if [ -d $out/man ]; then
-      mv $out/man $out/share/man
-    fi
-    runHook postInstall
-  '';
-
-  # Use preFixup instead of fixupPhase
-  # because we want the default fixupPhase as well
-  preFixup = ''
-        bin_files=$(find $out/bin -type f ! -name common ! -name common-shared)
-        for f in $bin_files ; do
-          wrapProgram $f \
-            --set JAVA_HOME ${jre} \
-            ${ if (lib.strings.hasPrefix "2" majorVersion) then
-                "--prefix PATH : ${coreutils}/bin " +
-                "--prefix PATH : ${gnugrep}/bin " +
-                "--prefix PATH : ${jre}/bin"
-               else
-                "--prefix PATH : '${ncurses.dev}/bin'"
-             }
-        done
-  '';
-
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/scalac -version 2>&1 | grep '^Scala compiler version ${version}'
-
-    ${ lib.strings.optionalString (lib.strings.hasPrefix "2" majorVersion)
-         "echo 'println(\"foo\"*3)' | $out/bin/scala 2>/dev/null | grep \"foofoofoo\""
-     }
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
-    maintainers = with maintainers; [ nequissimus kashw2 karolchmist virusdave ];
-  };
+{
+  scala_2_10 = callPackage ./package.nix { majorVersion = "2.10"; jre = jdk8; };
+  scala_2_11 = callPackage ./package.nix { majorVersion = "2.11"; jre = jdk8; };
+  scala_2_12 = callPackage ./package.nix { majorVersion = "2.12"; };
+  scala_2_13 = callPackage ./package.nix { majorVersion = "2.13"; };
+  scala_3_3 = callPackage ./package.nix { majorVersion = "3.3"; };
+  scala_3_4 = callPackage ./package.nix { majorVersion = "3.4"; };
 }
diff --git a/pkgs/development/compilers/scala/package.nix b/pkgs/development/compilers/scala/package.nix
new file mode 100644
index 000000000000..c5191c58dc19
--- /dev/null
+++ b/pkgs/development/compilers/scala/package.nix
@@ -0,0 +1,156 @@
+{ stdenv, lib, fetchurl, makeWrapper, jre, gnugrep, coreutils, writeScript
+, common-updater-scripts, git, gnused, nix, nixfmt-classic, majorVersion
+, ncurses
+}:
+
+let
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
+  };
+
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
+
+  propagatedBuildInputs = [ jre ] ++
+    lib.optional (lib.strings.hasPrefix "3" majorVersion) ncurses.dev;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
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
+  '';
+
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eec7be032111..0117254f64bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16600,12 +16600,13 @@ with pkgs;
 
   roswell = callPackage ../development/tools/roswell { };
 
-  scala_2_10 = callPackage ../development/compilers/scala { majorVersion = "2.10"; jre = jdk8; };
-  scala_2_11 = callPackage ../development/compilers/scala { majorVersion = "2.11"; jre = jdk8; };
-  scala_2_12 = callPackage ../development/compilers/scala { majorVersion = "2.12"; };
-  scala_2_13 = callPackage ../development/compilers/scala { majorVersion = "2.13"; };
-  scala_3_3 = callPackage ../development/compilers/scala { majorVersion = "3.3"; };
-  scala_3_4 = callPackage ../development/compilers/scala { majorVersion = "3.4"; };
+  inherit (callPackage ../development/compilers/scala { })
+    scala_2_10
+    scala_2_11
+    scala_2_12
+    scala_2_13
+    scala_3_3
+    scala_3_4;
 
   # Recommended for libraries
   scala-lts = scala_3_3;
