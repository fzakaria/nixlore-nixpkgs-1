From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] bisoncpp: 6.04.00 -> 6.09.00
Date: Mon, 07 Oct 2024 15:16:56 +0000
Message-ID: <347109.patch.8b29c72ae2a6@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/8b29c72ae2a6d6dde06a55d67a3124e509aa074a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0000-parameterize-license-file.patch      | 15 +++++++++
 pkgs/by-name/bi/bisoncpp/package.nix          | 31 +++++++++++++------
 2 files changed, 37 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/bi/bisoncpp/0000-parameterize-license-file.patch

diff --git a/pkgs/by-name/bi/bisoncpp/0000-parameterize-license-file.patch b/pkgs/by-name/bi/bisoncpp/0000-parameterize-license-file.patch
new file mode 100644
index 000000000000..0739b4b12cd5
--- /dev/null
+++ b/pkgs/by-name/bi/bisoncpp/0000-parameterize-license-file.patch
@@ -0,0 +1,15 @@
+diff -Naur bisoncpp-sources-6.09.00-old/bisonc++/documentation/manual/conditions/gpl.yo bisoncpp-sources-6.09.00-new/bisonc++/documentation/manual/conditions/gpl.yo
+--- bisoncpp-sources-6.09.00-old/bisonc++/documentation/manual/conditions/gpl.yo	1969-12-31 21:00:01.000000000 -0300
++++ bisoncpp-sources-6.09.00-new/bisonc++/documentation/manual/conditions/gpl.yo	2024-10-07 17:19:52.344796158 -0300
+@@ -1,9 +1,9 @@
+ The text of the em(GNU General Public License) (GPL) is frequently found in
+ files named tt(COPYING). On em(Debian) systems the GPL may be found in the
+-file tt(/usr/share/common-licenses/GPL). Alternatively, visit 
++file tt(@license_file@). Alternatively, visit 
+ lurl(https://www.gnu.org/licenses/gpl-3.0.en.html).
+ 
+ The GPL is shown below:
+ 
+-verbinclude(../../../LICENSE)
++verbinclude(@license_file@)
+ 
diff --git a/pkgs/by-name/bi/bisoncpp/package.nix b/pkgs/by-name/bi/bisoncpp/package.nix
index 9ec7a35fb373..0ccaafa14d48 100644
--- a/pkgs/by-name/bi/bisoncpp/package.nix
+++ b/pkgs/by-name/bi/bisoncpp/package.nix
@@ -10,14 +10,14 @@
 }:
 
 let
-  gpl = fetchurl {
-    url = "https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt";
-    hash = "sha256-7a72Msu2Q+TnoiFxemxEGkwafJGObk1W3rw9hzmyM/Y=";
+  gpl3PlusText = fetchurl {
+    url = "https://www.gnu.org/licenses/gpl-3.0.txt";
+    hash = "sha256-OXLcl0T2SZ8Pmy2/dmlvKuetivmyPd5m1q+Gyd+zaYY=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bisoncpp";
-  version = "6.04.00";
+  version = "6.09.00";
 
   src = fetchFromGitLab {
     name = "bisoncpp-sources-${finalAttrs.version}";
@@ -25,9 +25,20 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fbb-git";
     repo = "bisoncpp";
     rev = finalAttrs.version;
-    hash = "sha256-lIsghqkj2Sg1MUFIY13KGPo9QHwrP2amphGBR2RcSSk=";
+    hash = "sha256-N3MiS4li1wQFDFr01fpXs3yH/Njjtd/OUHQsekiNjks=";
   };
 
+  patches = [
+    # Self-explaining, I think
+    ./0000-parameterize-license-file.patch
+  ];
+
+  patchFlags = [
+    # Because I changed the sourceRoot and the patch was written for the
+    # original root
+    "-p2"
+  ];
+
   buildInputs = [ bobcat ];
 
   nativeBuildInputs = [
@@ -43,8 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace INSTALL.im --replace-fail /usr $out
     patchShebangs .
-    substituteInPlace documentation/manual/conditions/gpl.yo \
-      --replace /usr/share/common-licenses/GPL ${gpl}    
+    license_file=${gpl3PlusText} substituteAllInPlace documentation/manual/conditions/gpl.yo
     for file in $(find documentation -type f); do
       substituteInPlace "$file" --replace-warn /usr $out
     done
@@ -71,9 +81,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://fbb-git.gitlab.io/bisoncpp/";
     description = "Parser generator like bison, but it generates C++ code";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "bisonc++";
-    maintainers = with lib.maintainers; [ raskin AndersonTorres ];
+    maintainers = with lib.maintainers; [
+      raskin
+      AndersonTorres
+    ];
     platforms = lib.platforms.all;
   };
 })
