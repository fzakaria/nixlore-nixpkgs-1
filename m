From: =?utf-8?q?Martin_Povi=C5=A1er?= <povik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensta: Add new package
Date: Fri, 22 Mar 2024 10:46:32 +0000
Message-ID: <298013.patch.5b8762d55049@nixpkgs.nixlore.dev>
In-Reply-To: <298013@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013/commits/5b8762d55049b34b0192e8f2d260b68fb4d50831
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 +++
 pkgs/by-name/op/opensta/package.nix | 68 +++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/op/opensta/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c3f16a3e3193..9441effb44f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15632,6 +15632,12 @@
     githubId = 146413;
     name = "Tobias Poschwatta";
   };
+  povik = {
+    email = "povik+nix@cutebit.org";
+    github = "povik";
+    githubId = 382160;
+    name = "Martin Povišer";
+  };
   poweredbypie = {
     name = "poweredbypie";
     github = "poweredbypie";
diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
new file mode 100644
index 000000000000..04f12a9391c4
--- /dev/null
+++ b/pkgs/by-name/op/opensta/package.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, cmake
+, flex
+, bison
+, swig4
+, fetchFromGitHub
+, fetchurl
+, tcl
+, tclreadline
+, zlib
+}:
+
+let
+  cudd = stdenv.mkDerivation rec {
+    pname = "cudd";
+    version = "3.0.0";
+
+    src = fetchurl {
+      url = "https://github.com/davidkebo/cudd/raw/main/cudd_versions/cudd-${version}.tar.gz";
+      hash = "sha256-uOlmtFYslqA+f76iOXKVh9ezldU8rcw5pyA7Sc9+62k=";
+    };
+
+    meta = with lib; {
+      description = "Package for manipulation of binary and other kinds of decision diagrams";
+      homepage = "https://davidkebo.com/cudd/";
+      license = licenses.bsd3;
+    };
+  };
+in stdenv.mkDerivation rec {
+  pname = "opensta";
+  version = "0-unstable-2024-03-21";
+
+  src = fetchFromGitHub {
+    owner = "parallaxsw";
+    repo = "OpenSTA";
+    rev = "8bf51ab7ee5c544d4f12d33f8f26c09a70914dfa";
+    hash = "sha256-As2jbIS04p5FsSCNtuQFuTLY3+nAAPMZsYjJnPQAcCU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    bison
+    swig4
+  ];
+
+  buildInputs = [
+    tcl
+    tclreadline
+    zlib
+    cudd
+  ];
+
+  cmakeFlags = [
+    "-DTCL_LIB_PATHS=${tcl}"
+    "-DUSE_TCL_READLINE=ON"
+    "-DUSE_CUDD=ON"
+    "-DCUDD_DIR=${cudd}"
+  ];
+
+  meta = with lib; {
+    description = "OpenSTA - Parallax Static Timing Analyzer";
+    homepage = "https://github.com/parallaxsw/OpenSTA";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.povik ];
+  };
+}
