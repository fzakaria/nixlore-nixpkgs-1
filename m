From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geist-font: 1.1.0 -> 1.3.0
Date: Tue, 30 Apr 2024 10:13:43 +0000
Message-ID: <307961.patch.022798394e5c@nixpkgs.nixlore.dev>
In-Reply-To: <307961@nixpkgs.nixlore.dev>
References: <307961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307961/commits/022798394e5ca0bbfed068c269fce7651778a234
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geist-font/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
index 34dd5dae26b8..9038398b5347 100644
--- a/pkgs/by-name/ge/geist-font/package.nix
+++ b/pkgs/by-name/ge/geist-font/package.nix
@@ -5,20 +5,20 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "geist-font";
-  version = "1.1.0";
+  version = "1.3.0";
 
   srcs = [
     (fetchzip {
       name = "geist-mono";
-      url = "https://github.com/vercel/geist-font/releases/download/${version}/Geist.Mono.zip";
+      url = "https://github.com/vercel/geist-font/releases/download/${version}/GeistMono-${version}.zip";
       stripRoot = false;
-      hash = "sha256-8I4O2+bJAlUiDIhbyXzAcwXP5qpmHoh4IfrFio7IZN8=";
+      hash = "sha256-w3gMtYt5pGrPco19yH4Z6Uo0ntzRc6WqPW4RYa2E0Fw=";
     })
     (fetchzip {
       name = "geist-sans";
-      url = "https://github.com/vercel/geist-font/releases/download/${version}/Geist.zip";
+      url = "https://github.com/vercel/geist-font/releases/download/${version}/Geist-${version}.zip";
       stripRoot = false;
-      hash = "sha256-nSN+Ql5hTd230w/u6VZyAZaPtFSaHGmMc6T1fgGTCME=";
+      hash = "sha256-DWLaVNKTzLWszy5fJUw7cOzSa27hilEucXV3snIk+0Q=";
     })
   ];
 
@@ -27,7 +27,9 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 geist-{mono,sans}/*/*.otf -t $out/share/fonts/opentype
+    install -Dm444 geist-{mono,sans}/*/*/*.otf -t $out/share/fonts/opentype
+    install -Dm444 geist-{mono,sans}/*/*/*.ttf -t $out/share/fonts/truetype
+    install -Dm444 geist-sans/Geist-${version}/LICENSE.TXT -t $out/share/doc/${pname}-${version}
 
     runHook postInstall
   '';
