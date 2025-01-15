From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberation-sans-narrow: fix cross build
Date: Wed, 15 Jan 2025 08:06:08 +0000
Message-ID: <373965.patch.f9fce578f327@nixpkgs.nixlore.dev>
In-Reply-To: <373965@nixpkgs.nixlore.dev>
References: <373965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373965/commits/f9fce578f327c1a62761295bad929e4c821ae1dd
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberation-sans-narrow/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liberation-sans-narrow/package.nix b/pkgs/by-name/li/liberation-sans-narrow/package.nix
index 0fd45c6c500e..7945a5b0a4fd 100644
--- a/pkgs/by-name/li/liberation-sans-narrow/package.nix
+++ b/pkgs/by-name/li/liberation-sans-narrow/package.nix
@@ -18,15 +18,17 @@ stdenv.mkDerivation rec {
     sha256 = "1qw554jbdnqkg6pjjl4cqkgsalq3398kzvww2naw30vykcz752bm";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     fontforge
     python3Packages.fonttools
     python3
   ];
 
   installPhase = ''
+    runHook preInstall
     find . -name '*Narrow*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
     install -m444 -Dt $out/doc/${pname}-${version} AUTHORS ChangeLog COPYING License.txt README.rst
+    runHook postInstall
   '';
 
   meta = with lib; {
