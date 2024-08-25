From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aegisub: change --replace to --replace-fail
Date: Sun, 25 Aug 2024 14:21:09 +0000
Message-ID: <337255.patch.e34f6f4457df@nixpkgs.nixlore.dev>
In-Reply-To: <337255@nixpkgs.nixlore.dev>
References: <337255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337255/commits/e34f6f4457df91e6bbdf66e652bdb84f3b29c10f
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegisub/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index a6d7b5e90692..7107d548410d 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
   # error: unknown type name 'NSUInteger'
   postPatch = ''
     substituteInPlace src/dialog_colorpicker.cpp \
-      --replace "NSUInteger" "size_t"
+      --replace-fail "NSUInteger" "size_t"
   '';
 
   env = {
