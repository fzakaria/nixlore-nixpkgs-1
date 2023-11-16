From: "x0ba" <dax@omg.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fonts: add github monaspace
Date: Thu, 16 Nov 2023 20:18:49 +0000
Message-ID: <267951.patch.13c94430da8d@nixpkgs.nixlore.dev>
In-Reply-To: <267951@nixpkgs.nixlore.dev>
References: <267951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267951/commits/13c94430da8d17dd5461bd9fc05d7dea67cf4a76
X-GitHub-Login: x0ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/monaspace/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/fonts/monaspace/default.nix b/pkgs/data/fonts/monaspace/default.nix
index bfb362096b5a..f5f961cb8066 100644
--- a/pkgs/data/fonts/monaspace/default.nix
+++ b/pkgs/data/fonts/monaspace/default.nix
@@ -6,20 +6,14 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/githubnext/monaspace/releases/download/v${version}/monaspace-v${version}.zip";
-    sha256 = "sha256-0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
+    sha256 = "sha256-H8NOS+pVkrY9DofuJhPR2OlzkF4fMdmP2zfDBfrk83A=";
     stripRoot = false;
   };
 
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-  doCheck = false;
-  dontFixup = true;
-
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 -t $out/share/fonts/opentype/ *.otf
+    install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')
 
     runHook postInstall
   '';
@@ -27,7 +21,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "An innovative superfamily of fonts for code";
     homepage = "https://github.com/githubnext/monaspace";
-    license = [ licenses.sil ];
+    license = [ licenses.ofl ];
     maintainers = [ maintainers.x0ba ];
     platforms = platforms.all;
   };
