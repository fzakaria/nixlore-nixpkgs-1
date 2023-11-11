From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! dmodman: init at 0.2.3
Date: Sat, 11 Nov 2023 17:57:27 +0000
Message-ID: <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
In-Reply-To: <266887@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887/commits/dafdde4ccdf7846a4ac1fbbe0adcb055ed3392f7
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmodman/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
index 85942cbefde7..94d7f56df947 100644
--- a/pkgs/by-name/dm/dmodman/package.nix
+++ b/pkgs/by-name/dm/dmodman/package.nix
@@ -38,9 +38,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = lib.optionalString nxmUrlHandler ''
-    mkdir -p $out/share/applications
-    substitute dmodman.desktop $out/share/applications/dmodman.desktop \
-      --replace 'Exec=dmodman' "Exec=$out/bin/dmodman"
+    install -Dm 644 dmodman.desktop out/share/applications/
   '';
 
   meta = {
