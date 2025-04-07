From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loadwatch: 1.1-1 -> 1.1-4
Date: Mon, 07 Apr 2025 19:04:31 +0000
Message-ID: <396892.patch.4ed08cd55609@nixpkgs.nixlore.dev>
In-Reply-To: <396892@nixpkgs.nixlore.dev>
References: <396892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396892/commits/4ed08cd55609ca9908fed4a5008b4180f4ee21be
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixes build by lifting https://github.com/NixOS/nixpkgs/pull/396704
  upstream
---
 pkgs/by-name/lo/loadwatch/package.nix | 30 +++++++++++++--------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
index 95990bc5190d..d3db7c30cd5b 100644
--- a/pkgs/by-name/lo/loadwatch/package.nix
+++ b/pkgs/by-name/lo/loadwatch/package.nix
@@ -1,28 +1,26 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromSourcehut,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "loadwatch";
-  version = "1.1-1-g6d2544c";
+  version = "1.1-4-g868bd29";
 
-  src = fetchgit {
-    url = "git://woffs.de/git/fd/loadwatch.git";
-    sha256 = "1bhw5ywvhyb6snidsnllfpdi1migy73wg2gchhsfbcpm8aaz9c9b";
-    rev = "6d2544c0caaa8a64bbafc3f851e06b8056c30e6e";
+  src = fetchFromSourcehut {
+    owner = "~woffs";
+    repo = "loadwatch";
+    hash = "sha256-/4kfGdpYJWQyb7mRaVUpyQQC5VP96bDsBDfM3XhcJXw=";
+    rev = finalAttrs.version;
   };
 
-  installPhase = ''
-    mkdir -p $out/bin
-    install loadwatch lw-ctl $out/bin
-  '';
+  makeFlags = [ "bindir=$(out)/bin" ];
 
-  meta = with lib; {
+  meta = {
     description = "Run a program using only idle cycles";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ woffs ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ woffs ];
+    platforms = lib.platforms.all;
   };
-}
+})
