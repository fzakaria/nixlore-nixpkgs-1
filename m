From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] gmp: remove C compiler reference from dev output
Date: Sun, 26 May 2024 19:09:38 +0000
Message-ID: <314920.patch.6d4d1fc05a5f@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/6d4d1fc05a5f38f044bd2c00aeed66ac4ed3c6d7
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/4.3.2.nix            |  4 ++++
 pkgs/development/libraries/gmp/5.1.x.nix            |  1 +
 pkgs/development/libraries/gmp/6.x.nix              |  4 ++++
 .../libraries/gmp/remove-cc-reference.patch         | 13 +++++++++++++
 4 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/libraries/gmp/remove-cc-reference.patch

diff --git a/pkgs/development/libraries/gmp/4.3.2.nix b/pkgs/development/libraries/gmp/4.3.2.nix
index e809ed926eda..dc7b62c4fc84 100644
--- a/pkgs/development/libraries/gmp/4.3.2.nix
+++ b/pkgs/development/libraries/gmp/4.3.2.nix
@@ -9,6 +9,10 @@ let self = stdenv.mkDerivation rec {
     sha256 = "0x8prpqi9amfcmi7r4zrza609ai9529pjaq0h4aw51i867064qck";
   };
 
+  patches = [
+    ./remove-cc-reference.patch
+  ];
+
   #outputs TODO: split $cxx due to libstdc++ dependency
   # maybe let ghc use a version with *.so shared with rest of nixpkgs and *.a added
   # - see #5855 for related discussion
diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
index e4fb89d054da..19ec78fc0a1a 100644
--- a/pkgs/development/libraries/gmp/5.1.x.nix
+++ b/pkgs/development/libraries/gmp/5.1.x.nix
@@ -23,6 +23,7 @@ let self = stdenv.mkDerivation rec {
   nativeBuildInputs = [ m4 ];
 
   patches = [
+    ./remove-cc-reference.patch
     ./5.1.3-CVE-2021-43618.patch
   ] ++ lib.optionals stdenv.isDarwin [
     ./need-size-t.patch
diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index 3187b529aa17..7e769acbeb2b 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -20,6 +20,10 @@ let self = stdenv.mkDerivation rec {
     hash = "sha256-rCghGnz7YJuuLiyNYFjWbI/pZDT3QM9v4uR7AA0cIMs=";
   };
 
+  patches = [
+    ./remove-cc-reference.patch
+  ];
+
   #outputs TODO: split $cxx due to libstdc++ dependency
   # maybe let ghc use a version with *.so shared with rest of nixpkgs and *.a added
   # - see #5855 for related discussion
diff --git a/pkgs/development/libraries/gmp/remove-cc-reference.patch b/pkgs/development/libraries/gmp/remove-cc-reference.patch
new file mode 100644
index 000000000000..620bf1ca530f
--- /dev/null
+++ b/pkgs/development/libraries/gmp/remove-cc-reference.patch
@@ -0,0 +1,13 @@
+--- a/gmp-h.in
++++ b/gmp-h.in
+@@ -2331,8 +2331,8 @@
+ };
+ 
+ /* Define CC and CFLAGS which were used to build this version of GMP */
+-#define __GMP_CC "@CC@"
+-#define __GMP_CFLAGS "@CFLAGS@"
++#define __GMP_CC "cc"
++#define __GMP_CFLAGS ""
+ 
+ /* Major version number is the value of __GNU_MP__ too, above. */
+ #define __GNU_MP_VERSION            6
