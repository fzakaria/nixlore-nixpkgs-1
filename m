From: "Andreas Wiese" <aw-nixos@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ham: 2023-10-06 -> 2025-02-25
Date: Tue, 18 Mar 2025 21:57:26 +0000
Message-ID: <391092.patch.057a4bb60e19@nixpkgs.nixlore.dev>
In-Reply-To: <391092@nixpkgs.nixlore.dev>
References: <391092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391092/commits/057a4bb60e19c7d3bb4317351be93b76c1b5fc31
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ham/package.nix               | 56 +++++++++++++++++++
 pkgs/development/perl-modules/ham/default.nix | 55 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/perl-packages.nix              |  2 -
 4 files changed, 56 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ha/ham/package.nix
 delete mode 100644 pkgs/development/perl-modules/ham/default.nix

diff --git a/pkgs/by-name/ha/ham/package.nix b/pkgs/by-name/ha/ham/package.nix
new file mode 100644
index 000000000000..3bc77e26475a
--- /dev/null
+++ b/pkgs/by-name/ha/ham/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  perlPackages,
+  fetchFromGitHub,
+  makeWrapper,
+  openssh,
+}:
+
+perlPackages.buildPerlPackage {
+  pname = "ham-unstable";
+  version = "2025-02-25";
+
+  src = fetchFromGitHub {
+    owner = "kernkonzept";
+    repo = "ham";
+    rev = "81b6f05fd91865c7d42b94a683388504489356dc";
+    hash = "sha256-a1JaUD/jrF7Yf+vyUoKQFjojxenmsCVw3Uo8u7RjPiQ=";
+  };
+
+  outputs = [ "out" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+  buildInputs = with perlPackages; [
+    GitRepository
+    URI
+    XMLParser
+  ];
+  propagatedBuildInputs = [
+    openssh
+  ];
+
+  preConfigure = ''
+    rm -f Makefile
+    touch Makefile.PL
+    patchShebangs .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib $out/bin
+    cp -r . $out/lib/ham
+
+    makeWrapper $out/lib/ham/ham $out/bin/ham --argv0 ham \
+      --prefix PATH : ${openssh}/bin
+  '';
+
+  meta = with lib; {
+    description = "Tool to manage big projects consisting of multiple loosely-coupled git repositories";
+    homepage = "https://github.com/kernkonzept/ham";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ aw ];
+    mainProgram = "ham";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/perl-modules/ham/default.nix b/pkgs/development/perl-modules/ham/default.nix
deleted file mode 100644
index 65d9701d614d..000000000000
--- a/pkgs/development/perl-modules/ham/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPerlPackage,
-  fetchFromGitHub,
-  makeWrapper,
-  openssh,
-  GitRepository,
-  URI,
-  XMLParser,
-}:
-
-buildPerlPackage {
-  pname = "ham-unstable";
-  version = "2023-10-06";
-
-  src = fetchFromGitHub {
-    owner = "kernkonzept";
-    repo = "ham";
-    rev = "90d104ce481ee8f9b770be4b37d97f34eef5f82f";
-    hash = "sha256-DeHH7k9K7CmQW6eOyf8TCV/HNYS30oFnI1b8ztBDk/o=";
-  };
-
-  outputs = [ "out" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-  propagatedBuildInputs = [
-    openssh
-    GitRepository
-    URI
-    XMLParser
-  ];
-
-  preConfigure = ''
-    patchShebangs .
-    touch Makefile.PL
-    rm -f Makefile
-  '';
-
-  installPhase = ''
-    mkdir -p $out/lib $out/bin
-    cp -r . $out/lib/ham
-
-    makeWrapper $out/lib/ham/ham $out/bin/ham --argv0 ham \
-      --prefix PATH : ${openssh}/bin
-  '';
-
-  meta = with lib; {
-    description = "Tool to manage big projects consisting of multiple loosely-coupled git repositories";
-    homepage = "https://github.com/kernkonzept/ham";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ aw ];
-    mainProgram = "ham";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db392a2b84ea..f60ba11fe048 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3592,8 +3592,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  ham = pkgs.perlPackages.ham;
-
   hdf5 = callPackage ../tools/misc/hdf5 {
     fortranSupport = false;
     fortran = gfortran;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5294bca52c80..df489d37af69 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11479,8 +11479,6 @@ with self; {
     };
   };
 
-  ham = callPackage ../development/perl-modules/ham { };
-
   HashFlatten = buildPerlPackage {
     pname = "Hash-Flatten";
     version = "1.19";
