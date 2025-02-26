From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redo-sh: 4.0.4 -> 4.0.6
Date: Wed, 26 Feb 2025 00:00:57 +0000
Message-ID: <385127.patch.3ceb4bb6546b@nixpkgs.nixlore.dev>
In-Reply-To: <385127@nixpkgs.nixlore.dev>
References: <385127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385127/commits/3ceb4bb6546b2cda5b60310a29f7441b52df63df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo-sh/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/redo-sh/package.nix b/pkgs/by-name/re/redo-sh/package.nix
index 9222bd0e6c72..4d9471f6a175 100644
--- a/pkgs/by-name/re/redo-sh/package.nix
+++ b/pkgs/by-name/re/redo-sh/package.nix
@@ -7,31 +7,36 @@
 }:
 
 stdenv.mkDerivation {
-  version = "4.0.4";
   pname = "redo-sh";
+  version = "4.0.6";
 
   src = fetchurl {
-    url = "http://news.dieweltistgarnichtso.net/bin/archives/redo-sh.tar.gz";
-    sha256 = "0d3hz3vy5qmjr9r4f8a5cx9hikpzs8h8f0fsl3dpbialf4wck24g";
+    url = "https://web.archive.org/web/20250225235353/http://news.dieweltistgarnichtso.net/bin/archives/redo-sh.tar.gz";
+    hash = "sha256-pDhCnMelCXK/Pp3jPXZog7HLBTgrsCvX4LAVapYvxl8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
   sourceRoot = ".";
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/share"
     mv man "$out/share"
     mv bin "$out"
     for p in $out/bin/*; do
       wrapProgram "$p" --prefix PATH : "$out/bin:${coreutils}/bin"
     done
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Redo implementation in Bourne Shell";
     homepage = "http://news.dieweltistgarnichtso.net/bin/redo-sh.html";
-    license = licenses.agpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ sternenseemann ];
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sternenseemann ];
   };
 }
