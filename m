From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-desktop: fix literal inclusion of '$out' (#410214)
Date: Fri, 23 May 2025 16:04:24 +0000
Message-ID: <410215.patch.75d860112a8b@nixpkgs.nixlore.dev>
In-Reply-To: <410215@nixpkgs.nixlore.dev>
References: <410215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410215/commits/75d860112a8b2eae0aead23d8f4b7e220209b40d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 766a203ac71765eb2604b7c13327b300e0cac601)
---
 pkgs/by-name/en/ente-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index da825fa1e6ef..4b4831c60a18 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Path to vips (otherwise it looks within the electron derivation)
   postPatch = ''
     substituteInPlace src/main/services/image.ts src/main.ts \
-      --replace-fail "process.resourcesPath" '"$out/share/ente-desktop/resources"'
+      --replace-fail "process.resourcesPath" "\"$out/share/ente-desktop/resources\""
   '';
 
   postConfigure = ''
