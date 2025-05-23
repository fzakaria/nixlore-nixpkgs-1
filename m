From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-desktop: fix literal inclusion of '$out'
Date: Fri, 23 May 2025 15:56:19 +0000
Message-ID: <410214.patch.5e75a252ee88@nixpkgs.nixlore.dev>
In-Reply-To: <410214@nixpkgs.nixlore.dev>
References: <410214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410214/commits/5e75a252ee88f2298400434880406e41ee005eb7
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
