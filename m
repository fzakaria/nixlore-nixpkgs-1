From: "Yureka" <gh@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/en/ente-desktop/package.nix
Date: Tue, 04 Mar 2025 16:27:57 +0000
Message-ID: <387042.patch.ee2ff2ba2cc4@nixpkgs.nixlore.dev>
In-Reply-To: <387042@nixpkgs.nixlore.dev>
References: <387042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387042/commits/ee2ff2ba2cc463f81800d4985f32c4f1f5e172cb
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/en/ente-desktop/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 01eaaf47c9c7..94d99835dd02 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -63,10 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Path to vips (otherwise it looks within the electron derivation)
   postPatch = ''
-    for file in src/main/services/image.ts src/main.ts
-    do
-      substituteInPlace $file --replace-fail "process.resourcesPath" "\"$out/share/ente-desktop/resources\""
-    done
+    substituteInPlace src/main/services/image.ts src/main.ts \
+      --replace-fail "process.resourcesPath" '"$out/share/ente-desktop/resources"'
   '';
 
   postConfigure = ''
