From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bookstack: Changed to allow themes directory to be writable
Date: Fri, 04 Jul 2025 06:27:57 +0000
Message-ID: <422309.patch.bc5a563b5479@nixpkgs.nixlore.dev>
In-Reply-To: <422309@nixpkgs.nixlore.dev>
References: <422309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422309/commits/bc5a563b5479c8ded7dfcf8ce753dd0385f53831
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookstack/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
index bbe3ca1c1cf8..23c08c0e27fd 100644
--- a/pkgs/by-name/bo/bookstack/package.nix
+++ b/pkgs/by-name/bo/bookstack/package.nix
@@ -27,10 +27,11 @@ php83.buildComposerProject2 (finalAttrs: {
   postInstall = ''
     chmod -R u+w $out/share
     mv $out/share/php/bookstack/* $out
-    rm -R $out/share $out/storage $out/bootstrap/cache $out/public/uploads
+    rm -R $out/share $out/storage $out/bootstrap/cache $out/public/uploads $out/themes
     ln -s ${dataDir}/storage $out/storage
     ln -s ${dataDir}/cache $out/bootstrap/cache
     ln -s ${dataDir}/public/uploads $out/public/uploads
+    ln -s ${dataDir}/themes $out/themes
   '';
 
   meta = {
