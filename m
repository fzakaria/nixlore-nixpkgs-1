From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monaspace: 1.101 -> 1.200
Date: Fri, 07 Feb 2025 15:10:18 +0000
Message-ID: <380110.patch.c228ddb56124@nixpkgs.nixlore.dev>
In-Reply-To: <380110@nixpkgs.nixlore.dev>
References: <380110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380110/commits/c228ddb5612405835ff8b33ca33e3314bf615e6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monaspace/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
index e99a51893513..2e04c1b59ea0 100644
--- a/pkgs/by-name/mo/monaspace/package.nix
+++ b/pkgs/by-name/mo/monaspace/package.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "monaspace";
-  version = "1.101";
+  version = "1.200";
 
   src = fetchzip {
     url = "https://github.com/githubnext/monaspace/releases/download/v${finalAttrs.version}/monaspace-v${finalAttrs.version}.zip";
     stripRoot = false;
-    hash = "sha256-o5s4XBuwqA4sJ5KhEn5oYttBj4ojekr/LO6Ww9oQRGw=";
+    hash = "sha256-j1xQYVxfTNDVuzCKvT5FbU29t8XsH4XqcZ477sjydts=";
   };
 
   outputs = [
@@ -23,6 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     pushd monaspace-v${finalAttrs.version}/fonts/
+    install -Dm644 frozen/*.ttf -t $out/share/fonts/truetype
     install -Dm644 otf/*.otf -t $out/share/fonts/opentype
     install -Dm644 variable/*.ttf -t $out/share/fonts/truetype
     install -Dm644 webfonts/*.woff -t $woff/share/fonts/woff
