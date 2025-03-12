From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haste-server: fix broken symlink
Date: Wed, 12 Mar 2025 01:26:50 +0000
Message-ID: <389135.patch.3b115aec2eac@nixpkgs.nixlore.dev>
In-Reply-To: <389135@nixpkgs.nixlore.dev>
References: <389135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389135/commits/3b115aec2eac0c2bf00b64d8e68db51b40dace61
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haste-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/haste-server/package.nix b/pkgs/by-name/ha/haste-server/package.nix
index 289449cf7b39..95a0317ca6d9 100644
--- a/pkgs/by-name/ha/haste-server/package.nix
+++ b/pkgs/by-name/ha/haste-server/package.nix
@@ -22,6 +22,7 @@ buildNpmPackage rec {
 
   postInstall = ''
     install -Dt "$out/share/haste-server" about.md
+    rm -rf "$out/lib/node_modules/haste/node_modules/.bin/"
   '';
 
   passthru = {
