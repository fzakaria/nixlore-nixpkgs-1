From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ente-desktop: fix tray icon
Date: Tue, 04 Mar 2025 16:27:56 +0000
Message-ID: <387042.patch.4498e00b80bb@nixpkgs.nixlore.dev>
In-Reply-To: <387042@nixpkgs.nixlore.dev>
References: <387042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387042/commits/4498e00b80bb2d4c2c75a9088fa896b326a3ec5b
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index c74c04eef2d5..01eaaf47c9c7 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Path to vips (otherwise it looks within the electron derivation)
   postPatch = ''
-    substituteInPlace src/main/services/image.ts --replace-fail "process.resourcesPath" "\"$out/share/ente-desktop/resources\""
+    for file in src/main/services/image.ts src/main.ts
+    do
+      substituteInPlace $file --replace-fail "process.resourcesPath" "\"$out/share/ente-desktop/resources\""
+    done
   '';
 
   postConfigure = ''
