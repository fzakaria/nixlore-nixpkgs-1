From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] krohnkite: use substituteInPlace instead of sed
Date: Sun, 08 Sep 2024 21:55:33 +0000
Message-ID: <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
In-Reply-To: <340606@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606/commits/5757e527383df13d5a09e1907aa416ca9459b469
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/krohnkite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
index bbc5ea39ee94..03b3e64adcfe 100644
--- a/pkgs/kde/third-party/krohnkite/default.nix
+++ b/pkgs/kde/third-party/krohnkite/default.nix
@@ -32,7 +32,6 @@ buildNpmPackage rec {
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
-    sed -i 's/7z a -tzip/zip -r/g' Makefile
   '';
 
   npmBuildScript = "tsc";
@@ -40,6 +39,7 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
+    substituteInPlace Makefile --replace-fail '7z a -tzip' 'zip -r'
     make krohnkite-${version}.kwinscript
     kpackagetool6 --type=KWin/Script --install=krohnkite-${version}.kwinscript --packageroot=$out/share/kwin/scripts
 
