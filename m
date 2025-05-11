From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkclean: expand meta.platforms to unix
Date: Sun, 11 May 2025 15:08:35 +0000
Message-ID: <406197.patch.2392a760aff7@nixpkgs.nixlore.dev>
In-Reply-To: <406197@nixpkgs.nixlore.dev>
References: <406197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406197/commits/2392a760aff76b365928b2dffdf71715795ecea0
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds for me on macos 12 x86_64
---
 pkgs/by-name/mk/mkclean/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/mk/mkclean/package.nix b/pkgs/by-name/mk/mkclean/package.nix
index ef63e7af3f91..13e6da9a0945 100644
--- a/pkgs/by-name/mk/mkclean/package.nix
+++ b/pkgs/by-name/mk/mkclean/package.nix
@@ -27,9 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.matroska.org";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ cawilliamson ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.unix;
   };
 })
