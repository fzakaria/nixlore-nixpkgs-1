From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.uniemoji: 0.6.0 -> 0.7.0
Date: Sat, 22 Feb 2025 04:04:23 +0000
Message-ID: <384143.patch.393d81ae24e7@nixpkgs.nixlore.dev>
In-Reply-To: <384143@nixpkgs.nixlore.dev>
References: <384143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384143/commits/393d81ae24e7ce87f14f94fde39198c73ae73be3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-uniemoji/allow-wrapping.patch         |  6 ++----
 .../ibus-engines/ibus-uniemoji/default.nix     | 18 ++++++++++--------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/allow-wrapping.patch b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/allow-wrapping.patch
index 434c85d3dbea..3a4b253af749 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/allow-wrapping.patch
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/allow-wrapping.patch
@@ -1,13 +1,11 @@
-diff --git a/uniemoji.xml.in b/uniemoji.xml.in
-index 5fbfd0f..6fb8ad3 100644
 --- a/uniemoji.xml.in
 +++ b/uniemoji.xml.in
 @@ -7,7 +7,7 @@
      <license>GPL</license>
      <author>Lalo Martins &lt;lalo.martins@gmail.com&gt;</author>
      <homepage>https://github.com/salty-horse/ibus-uniemoji</homepage>
--    <exec>@PYTHON@ @DATADIR@/ibus-uniemoji/uniemoji.py --ibus</exec>
-+    <exec>@DATADIR@/ibus-uniemoji/uniemoji.py --ibus</exec>
+-    <exec>@PYTHON@ @DATADIR@/ibus-uniemoji/ibus.py --ibus</exec>
++    <exec>@DATADIR@/ibus-uniemoji/ibus.py --ibus</exec>
      <textdomain>uniemoji</textdomain>
      <engines>
          <engine>
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix
index d27362986091..09d1b57c1646 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ibus-uniemoji";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "salty-horse";
     repo = "ibus-uniemoji";
-    rev = "v${version}";
-    sha256 = "121zh3q0li1k537fcvbd4ns4jgl9bbb9gm9ihy8cfxgirv38lcfa";
+    tag = "v${version}";
+    hash = "sha256-iP72lExXnLFeWNJQfaDI/T4tRlXjHbRy+1X8+cAT+Zo=";
   };
 
   patches = [
@@ -52,18 +52,20 @@ stdenv.mkDerivation rec {
   ];
 
   postFixup = ''
-    wrapGApp $out/share/ibus-uniemoji/uniemoji.py
+    chmod +x      "$out/share/ibus-uniemoji/ibus.py"
+    patchShebangs "$out/share/ibus-uniemoji/ibus.py"
+    wrapGApp      "$out/share/ibus-uniemoji/ibus.py"
   '';
 
-  meta = with lib; {
+  meta = {
     isIbusEngine = true;
     description = "Input method (ibus) for entering unicode symbols and emoji by name";
     homepage = "https://github.com/salty-horse/ibus-uniemoji";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3
       mit
     ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ aske ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aske ];
   };
 }
