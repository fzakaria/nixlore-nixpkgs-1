From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmake: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 16:11:08 +0000
Message-ID: <337283.patch.a5868d590bfd@nixpkgs.nixlore.dev>
In-Reply-To: <337283@nixpkgs.nixlore.dev>
References: <337283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337283/commits/a5868d590bfd21057f8db70d84aff226b100ed64
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
index 3d21eb39455f..34036316a865 100644
--- a/pkgs/by-name/bm/bmake/package.nix
+++ b/pkgs/by-name/bm/bmake/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i unit-tests/Makefile \
       -e '/deptgt-delete_on_error/d' \
       -e '/shell-ksh/d'
-    substituteInPlace unit-tests/opt-chdir.exp --replace "File name" "Filename"
+    substituteInPlace unit-tests/opt-chdir.exp --replace-fail "File name" "Filename"
   '';
 
   buildPhase = ''
