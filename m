From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radamsa: 0.6 -> 0.7
Date: Sun, 23 Feb 2025 07:59:11 +0000
Message-ID: <384451.patch.74dfd23b0a8f@nixpkgs.nixlore.dev>
In-Reply-To: <384451@nixpkgs.nixlore.dev>
References: <384451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384451/commits/74dfd23b0a8ff5c03409fe2641766243167d7134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radamsa/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/radamsa/package.nix b/pkgs/by-name/ra/radamsa/package.nix
index 36d5870b231a..e12901f55613 100644
--- a/pkgs/by-name/ra/radamsa/package.nix
+++ b/pkgs/by-name/ra/radamsa/package.nix
@@ -10,26 +10,36 @@ let
   # Fetch explicitly, otherwise build will try to do so
   owl = fetchurl {
     name = "ol.c.gz";
-    url = "https://gitlab.com/owl-lisp/owl/uploads/0d0730b500976348d1e66b4a1756cdc3/ol-0.1.19.c.gz";
-    sha256 = "0kdmzf60nbpvdn8j3l51i9lhcwfi4aw1zj4lhbp4adyg8n8pp4c6";
+    url = "https://haltp.org/files/ol-0.2.2.c.gz";
+    hash = "sha256-/KhdrjaRAQhZjYpKJE33qMJxnngDrEbScHYuzkrvxVw=";
+  };
+  hex = fetchFromGitLab {
+    owner = "owl-lisp";
+    repo = "hex";
+    rev = "e95ebd38e4f7ef8e3d4e653f432e43ce0a804ca6";
+    hash = "sha256-OT04EGun8nKR6D55bMx8xj20dSFwxI7zP/8sdeFZAHQ=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "radamsa";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitLab {
     owner = "akihe";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0mi1mwvfnlpblrbmp0rcyf5p74m771z6nrbsly6cajyn4mlpmbaq";
+    repo = "radamsa";
+    tag = "v${version}";
+    hash = "sha256-cwTE+8mZujuVbm8vOpqGWCAYMwrWUXzLP7k3y7UoKtU=";
   };
 
   patchPhase = ''
     substituteInPlace ./tests/bd.sh  \
-      --replace "/bin/echo" echo
+      --replace-fail "/bin/echo" echo
+    substituteInPlace Makefile  \
+      --replace-fail "cd lib && git clone https://gitlab.com/owl-lisp/hex.git" ""
 
     ln -s ${owl} ol.c.gz
+    mkdir lib
+    ln -s ${hex} lib/hex
 
     patchShebangs tests
   '';
@@ -40,14 +50,18 @@ stdenv.mkDerivation rec {
   ];
 
   nativeCheckInputs = [ bash ];
+
   doCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "General purpose fuzzer";
     mainProgram = "radamsa";
     longDescription = "Radamsa is a general purpose data fuzzer. It reads data from given sample files, or standard input if none are given, and outputs modified data. It is usually used to generate malformed data for testing programs.";
     homepage = "https://gitlab.com/akihe/radamsa";
     maintainers = [ ];
+    license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
 }
