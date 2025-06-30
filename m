From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] star: cleanup and enable x86_64-darwin
Date: Mon, 30 Jun 2025 05:00:06 +0000
Message-ID: <421164.patch.90c4f45b3e3c@nixpkgs.nixlore.dev>
In-Reply-To: <421164@nixpkgs.nixlore.dev>
References: <421164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421164/commits/90c4f45b3e3c34797bf5ef163febd7d4e7ba788c
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
index 43a4989962e2..0bd0790ddd23 100644
--- a/pkgs/by-name/st/star/package.nix
+++ b/pkgs/by-name/st/star/package.nix
@@ -19,10 +19,6 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "${src.name}/source";
 
-  postPatch = ''
-    substituteInPlace Makefile --replace "/bin/rm" "rm"
-  '';
-
   nativeBuildInputs = [ xxd ];
 
   buildInputs = [ zlib ];
@@ -44,7 +40,10 @@ stdenv.mkDerivation rec {
     description = "Spliced Transcripts Alignment to a Reference";
     homepage = "https://github.com/alexdobin/STAR";
     license = licenses.gpl3Plus;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
     maintainers = [ maintainers.arcadio ];
   };
 }
