From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bic: 1.0.0 -> 1.0.0-unstable-2022-02-16
Date: Wed, 14 May 2025 10:51:40 +0000
Message-ID: <406994.patch.8c28996bad55@nixpkgs.nixlore.dev>
In-Reply-To: <406994@nixpkgs.nixlore.dev>
References: <406994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406994/commits/8c28996bad558edf38710bdd896b7373700d25f9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bic/package.nix | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
index 452e14250925..2a57ca0d5466 100644
--- a/pkgs/by-name/bi/bic/package.nix
+++ b/pkgs/by-name/bi/bic/package.nix
@@ -5,44 +5,59 @@
   readline,
   autoreconfHook,
   autoconf-archive,
+  gcc,
   gmp,
   flex,
   bison,
+  libffi,
+  makeWrapper,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
   pname = "bic";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2022-02-16";
 
   src = fetchFromGitHub {
     owner = "hexagonal-sun";
     repo = "bic";
-    rev = "v${version}";
-    sha256 = "1ws46h1ngzk14dspmsggj9535yl04v9wh8v4gb234n34rdkdsyyw";
+    rev = "b224d2776fdfe84d02eb96a21880a9e4ceeb3065";
+    hash = "sha256-6na7/kCXhHN7utbvXvTWr3QG4YhDww9AkilyKf71HlM=";
   };
 
   buildInputs = [
     readline
+    gcc
     gmp
   ];
+
   nativeBuildInputs = [
     autoreconfHook
     autoconf-archive
     bison
     flex
+    gcc
+    libffi
+    makeWrapper
+    pkg-config
   ];
 
-  meta = with lib; {
+  postInstall = ''
+    wrapProgram $out/bin/bic \
+      --prefix PATH : ${lib.makeBinPath [ gcc ]}
+  '';
+
+  meta = {
     description = "C interpreter and API explorer";
     mainProgram = "bic";
     longDescription = ''
       bic This a project that allows developers to explore and test C-APIs using a
       read eval print loop, also known as a REPL.
     '';
-    license = with licenses; [ gpl2Plus ];
+    license = with lib.licenses; [ gpl2Plus ];
     homepage = "https://github.com/hexagonal-sun/bic";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ hexagonal-sun ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ hexagonal-sun ];
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
