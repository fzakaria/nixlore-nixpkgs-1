From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nabi: 1.0.0 -> 1.0.1
Date: Sun, 23 Mar 2025 11:52:43 +0000
Message-ID: <392355.patch.cb034500d90d@nixpkgs.nixlore.dev>
In-Reply-To: <392355@nixpkgs.nixlore.dev>
References: <392355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392355/commits/cb034500d90d69b24ead6bcc2b275d4c232769ac
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to 1.0.1
- switch `src` to `fetchFromGitHub` as there are no sources for 1.0.1
in "Google Code Archive"
- add `autoconf` and `automake` to run provided `autogen.sh`
---
 pkgs/by-name/na/nabi/package.nix | 39 +++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/na/nabi/package.nix b/pkgs/by-name/na/nabi/package.nix
index dbeedd39f7a0..2f5d3de9f995 100644
--- a/pkgs/by-name/na/nabi/package.nix
+++ b/pkgs/by-name/na/nabi/package.nix
@@ -1,34 +1,51 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   gtk2,
   libhangul,
+  autoconf,
+  automake,
 }:
 
 stdenv.mkDerivation rec {
   pname = "nabi";
-  version = "1.0.0";
+  version = "1.0.1";
 
-  src = fetchurl {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/nabi/nabi-${version}.tar.gz";
-    sha256 = "0craa24pw7b70sh253arv9bg9sy4q3mhsjwfss3bnv5nf0xwnncw";
+  src = fetchFromGitHub {
+    owner = "libhangul";
+    repo = "nabi";
+    tag = "nabi-${version}";
+    hash = "sha256-C6K8sXVCGf45VZtGSCB5emFzZPV21kG9JxAwBHRiFsY=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+  ];
+
   buildInputs = [
     gtk2
     libhangul
   ];
 
-  meta = with lib; {
+  postPatch = ''
+    patchShebangs ./autogen.sh
+  '';
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = {
     description = "Easy Hangul XIM";
     mainProgram = "nabi";
-    homepage = "https://github.com/choehwanjin/nabi";
+    homepage = "https://github.com/libhangul/nabi";
     changelog = "https://github.com/libhangul/nabi/blob/nabi-${version}/NEWS";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.ianwookim ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ianwookim ];
+    platforms = lib.platforms.linux;
   };
 }
