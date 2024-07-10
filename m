From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: replace sha256 attribute with hash in fetchFromBitBucket
Date: Wed, 10 Jul 2024 05:31:37 +0000
Message-ID: <326028.patch.5f85d51a9b31@nixpkgs.nixlore.dev>
In-Reply-To: <326028@nixpkgs.nixlore.dev>
References: <326028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326028/commits/5f85d51a9b3134fb25aa05f68a52817010c24013
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vcv-rack/default.nix              | 4 ++--
 pkgs/applications/radio/js8call/default.nix               | 2 +-
 pkgs/applications/science/math/lrcalc/default.nix         | 2 +-
 pkgs/applications/science/math/speedcrunch/default.nix    | 2 +-
 pkgs/development/libraries/libtcod/default.nix            | 2 +-
 pkgs/development/libraries/science/math/m4ri/default.nix  | 2 +-
 pkgs/development/libraries/science/math/m4rie/default.nix | 2 +-
 pkgs/development/octave-modules/octclip/default.nix       | 2 +-
 pkgs/development/octave-modules/octproj/default.nix       | 2 +-
 pkgs/development/python-modules/pyparser/default.nix      | 2 +-
 pkgs/development/tools/misc/xxdiff/default.nix            | 2 +-
 pkgs/games/ecwolf/default.nix                             | 2 +-
 pkgs/games/lzwolf/default.nix                             | 2 +-
 pkgs/servers/u9fs/default.nix                             | 2 +-
 pkgs/tools/X11/xannotate/default.nix                      | 2 +-
 pkgs/tools/networking/bore/default.nix                    | 2 +-
 16 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
index 0d02e5a686a1..454582f959ec 100644
--- a/pkgs/applications/audio/vcv-rack/default.nix
+++ b/pkgs/applications/audio/vcv-rack/default.nix
@@ -37,13 +37,13 @@ let
     owner = "jpommier";
     repo = "pffft";
     rev = "38946c766c1afecfa4c5945af77913e38b3cec31";
-    sha256 = "1w6g9v9fy7bavqacb6qw1nxhcik2w36cvl2d7b0bh68w0pd70j5q";
+    hash = "sha256-uEhw2gUcGbjAOk3QzczgYkYGuw0cm8UU3mod79JOz/A=";
   };
   fuzzysearchdatabase-source = fetchFromBitbucket {
     owner = "j_norberg";
     repo = "fuzzysearchdatabase";
     rev = "23122d1ff60d936fd766361a30210c954e0c5449";
-    sha256 = "1s88blx1rn2racmb8n5g0kh1ym7v21573l5m42c4nz266vmrvrvz";
+    hash = "sha256-f+ed6zZGfEuYILXQcUoQ+1Qf4ASvWLQqU1nYHDpdCOk=";
   };
   nanovg-source = fetchFromGitHub {
     owner = "VCVRack";
diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
index e89d3445697f..b66d9c94e65e 100644
--- a/pkgs/applications/radio/js8call/default.nix
+++ b/pkgs/applications/radio/js8call/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     owner = "widefido";
     repo = pname;
     rev = "v${version}-ga";
-    sha256 = "sha256-mFPhiAAibCiAkLrysAmIQalVCGd9ips2lqbAsowYprY=";
+    hash = "sha256-mFPhiAAibCiAkLrysAmIQalVCGd9ips2lqbAsowYprY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/science/math/lrcalc/default.nix b/pkgs/applications/science/math/lrcalc/default.nix
index 0d968e016179..34acdefa4ac8 100644
--- a/pkgs/applications/science/math/lrcalc/default.nix
+++ b/pkgs/applications/science/math/lrcalc/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "asbuch";
     repo = "lrcalc";
     rev = "lrcalc-${version}";
-    sha256 = "0s3amf3z75hnrjyszdndrvk4wp5p630dcgyj341i6l57h43d1p4k";
+    hash = "sha256-k9zQBoGnUBMDGdI/1sAwt1xO5s7Ntq+9zBaW84eramg=";
   };
 
   doCheck = true;
diff --git a/pkgs/applications/science/math/speedcrunch/default.nix b/pkgs/applications/science/math/speedcrunch/default.nix
index 021c1bedc348..a1a6b7e27ef0 100644
--- a/pkgs/applications/science/math/speedcrunch/default.nix
+++ b/pkgs/applications/science/math/speedcrunch/default.nix
@@ -8,7 +8,7 @@ mkDerivation rec {
     owner = "heldercorreia";
     repo = pname;
     rev = "74756f3438149c01e9edc3259b0f411fa319a22f";
-    sha256 = "sha256-XxQv+A5SfYXFIRK7yacxGHHne1Q93pwCGeHhchIKizU=";
+    hash = "sha256-XxQv+A5SfYXFIRK7yacxGHHne1Q93pwCGeHhchIKizU=";
   };
 
   buildInputs = [ qtbase qttools ];
diff --git a/pkgs/development/libraries/libtcod/default.nix b/pkgs/development/libraries/libtcod/default.nix
index 3674f25b4659..1c5f238fa0b0 100644
--- a/pkgs/development/libraries/libtcod/default.nix
+++ b/pkgs/development/libraries/libtcod/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     owner = "libtcod";
     repo = "libtcod";
     rev = "1.5.1";
-    sha256 = "1ibsnmnim712npxkqklc5ibnd32hgsx2yzyfzzc5fis5mhinbl63";
+    hash = "sha256-w9BlI6xFR1fY/85/L7p+UIxmVyyMTjz7tSKcGm21esU=";
   };
 
   prePatch = ''
diff --git a/pkgs/development/libraries/science/math/m4ri/default.nix b/pkgs/development/libraries/science/math/m4ri/default.nix
index 26e26e4ffdbc..79c8a63a7517 100644
--- a/pkgs/development/libraries/science/math/m4ri/default.nix
+++ b/pkgs/development/libraries/science/math/m4ri/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     owner = "malb";
     repo = "m4ri";
     rev = "release-${version}";
-    sha256 = "1dxgbv6zdyki3h61qlv7003wzhy6x14zmcaz9x19md1i7ng07w1k";
+    hash = "sha256-M/ADnj0xtJpCT1+x+knoxsPPBwBnUxwMHHH69s1er7c=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/libraries/science/math/m4rie/default.nix b/pkgs/development/libraries/science/math/m4rie/default.nix
index ac513297f159..b24897c23e5e 100644
--- a/pkgs/development/libraries/science/math/m4rie/default.nix
+++ b/pkgs/development/libraries/science/math/m4rie/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "malb";
     repo = "m4rie";
     rev = "release-${version}";
-    sha256 = "sha256-bjAcxfXsC6+jPYC472CN78jm4UljJQlkWyvsqckCDh0=";
+    hash = "sha256-bjAcxfXsC6+jPYC472CN78jm4UljJQlkWyvsqckCDh0=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/octave-modules/octclip/default.nix b/pkgs/development/octave-modules/octclip/default.nix
index c70a5ffc137a..e69713116ff2 100644
--- a/pkgs/development/octave-modules/octclip/default.nix
+++ b/pkgs/development/octave-modules/octclip/default.nix
@@ -11,7 +11,7 @@ buildOctavePackage rec {
     owner = "jgpallero";
     repo = pname;
     rev = "OctCLIP-${version}";
-    sha256 = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
+    hash = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
   };
 
   # The only compilation problem is that no formatting specifier was provided
diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
index bc0dd4ea2132..8310b143fb2a 100644
--- a/pkgs/development/octave-modules/octproj/default.nix
+++ b/pkgs/development/octave-modules/octproj/default.nix
@@ -12,7 +12,7 @@ buildOctavePackage rec {
     owner = "jgpallero";
     repo = pname;
     rev = "OctPROJ-${version}";
-    sha256 = "sha256-d/Zf172Etj+GA0cnGsQaKMjOmirE7Hwyj4UECpg7QFM=";
+    hash = "sha256-d/Zf172Etj+GA0cnGsQaKMjOmirE7Hwyj4UECpg7QFM=";
   };
 
   # The sed changes below allow for the package to be compiled.
diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
index 7b78bf6f27f0..ee906c888b62 100644
--- a/pkgs/development/python-modules/pyparser/default.nix
+++ b/pkgs/development/python-modules/pyparser/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "rw_grim";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0aplb4zdpgbpmaw9qj0vr7qip9q5w7sl1m1lp1nc9jmjfij9i0hf";
+    hash = "sha256-DoKYZHSyysRsuDTUQPXhBacb8ckbSJy4qne92z5Z9Co=";
   };
 
   postPatch = "sed -i 's/parse==/parse>=/' requirements.txt";
diff --git a/pkgs/development/tools/misc/xxdiff/default.nix b/pkgs/development/tools/misc/xxdiff/default.nix
index 87097ef819e3..c1a09975b74b 100644
--- a/pkgs/development/tools/misc/xxdiff/default.nix
+++ b/pkgs/development/tools/misc/xxdiff/default.nix
@@ -10,7 +10,7 @@ mkDerivation rec {
     owner = "blais";
     repo = pname;
     rev = "5e5f885dfc43559549a81c59e9e8c9525306356a";
-    sha256 = "0gbvxrkwkbvag3298j89smszghpr8ilxxfb0cvsknfqdf15b296w";
+    hash = "sha256-3CSxSnANOzv1ZmC53mlE+cL3ddUJSZTEeGqvyWfuez0=";
   };
 
   nativeBuildInputs = [ bison docutils flex qmake ];
diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
index 8bbbc53a0dcd..61764823145e 100644
--- a/pkgs/games/ecwolf/default.nix
+++ b/pkgs/games/ecwolf/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
+    hash = "sha256-V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ]
diff --git a/pkgs/games/lzwolf/default.nix b/pkgs/games/lzwolf/default.nix
index 7e3e932ba5cf..d2053d20e146 100644
--- a/pkgs/games/lzwolf/default.nix
+++ b/pkgs/games/lzwolf/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     owner = "linuxwolf6";
     repo = "lzwolf";
     rev = "a24190604296e16941c601b57afe4350462fc659";
-    sha256 = "sha256-CtBdvk6LXb/ll92Fxig/M4t4QNj8dNFJYd8F99b47kQ=";
+    hash = "sha256-CtBdvk6LXb/ll92Fxig/M4t4QNj8dNFJYd8F99b47kQ=";
   };
 
   patches = [
diff --git a/pkgs/servers/u9fs/default.nix b/pkgs/servers/u9fs/default.nix
index cb85a972e034..f952c83fd042 100644
--- a/pkgs/servers/u9fs/default.nix
+++ b/pkgs/servers/u9fs/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
     owner = "plan9-from-bell-labs";
     repo = "u9fs";
     rev = "d65923fd17e8b158350d3ccd6a4e32b89b15014a";
-    sha256 = "0h06l7ciikp3gzrr550z0fyrfp3y2067dfd3rxxw0q95z4l6vhy1";
+    hash = "sha256-wcNtKPklYcB7z6O5dgwQflyXvQMflJLzf+POGNmhBkA=";
   };
 
   installPhase = ''
diff --git a/pkgs/tools/X11/xannotate/default.nix b/pkgs/tools/X11/xannotate/default.nix
index 9c2a4ce35334..26754fefcbfc 100644
--- a/pkgs/tools/X11/xannotate/default.nix
+++ b/pkgs/tools/X11/xannotate/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
     owner = "blais";
     repo = pname;
     rev = "e5591c2ec67ca39988f1fb2966e94f0f623f9aa7";
-    sha256 = "02jy19if0rnbxvs6b0l5mi9ifvdj2qmv0pv278v9kfs0kvir68ik";
+    hash = "sha256-MyKT455Au5k2OmJfsCsWsm0XU6yFgmX07stm4GIKXgo=";
   };
 
   patches = [
diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
index 1ffbe6a603d3..0e163f1d8c09 100644
--- a/pkgs/tools/networking/bore/default.nix
+++ b/pkgs/tools/networking/bore/default.nix
@@ -8,7 +8,7 @@ rustPlatform.buildRustPackage rec {
     owner = "delan";
     repo = "nonymous";
     rev = "${pname}-${version}";
-    sha256 = "1fdnnx7d18gj4rkv1dc6q379dqabl66zks9i0rjarjwcci8m30d9";
+    hash = "sha256-qYFRUWSMy6xkBjHp+Y2hS+GWzsCGtbBnJvKh0E63trk=";
   };
 
   cargoSha256 = "1xlbfzmy0wjyz3jpr17r4ma4i79d9b32yqwwi10vrcjzr7vsyhmx";
