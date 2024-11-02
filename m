From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gnuk: 1.2.14 -> 2.2
Date: Sat, 02 Nov 2024 21:16:56 +0000
Message-ID: <353217.patch.cab0d917f430@nixpkgs.nixlore.dev>
In-Reply-To: <353217@nixpkgs.nixlore.dev>
References: <353217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353217/commits/cab0d917f430d0608e39e1f097f5f00c36232b5d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken, as they switched from newlib to picolib.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/misc/gnuk/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/gnuk/default.nix b/pkgs/misc/gnuk/default.nix
index 46a98ed19866..af4e7d371f1e 100644
--- a/pkgs/misc/gnuk/default.nix
+++ b/pkgs/misc/gnuk/default.nix
@@ -1,26 +1,28 @@
 {
   lib,
   stdenv,
+  fetchFromGitLab,
   gcc-arm-embedded,
   binutils-arm-embedded,
   makeWrapper,
   python3Packages,
-  fetchgit,
 
   # Extra options
   vid ? "234b",
   pid ? "0000",
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnuk";
+  version = "2.2";
 
-  version = "1.2.14";
-
-  src = fetchgit {
-    url = "git://git.gniibe.org/gnuk/gnuk.git";
-    rev = "177ef67edfa2306c2a369a037362385c354083e1";
-    sha256 = "16wa3xsaq4r8caw6c24hnv4j78bklacix4in2y66j35h68ggr3j1";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "gnuk-team";
+    repo = "gnuk/gnuk";
+    rev = "release/${finalAttrs.version}";
+    hash = "sha256-qY/dwkcPJiPx/+inSxH7w7a0v3cWUQDX+NYJwUjnkMY=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
@@ -65,4 +67,4 @@ stdenv.mkDerivation {
     license = licenses.gpl3;
     platforms = with platforms; linux;
   };
-}
+})
