From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] - Removed preConfigure step
Date: Sun, 20 Apr 2025 09:18:57 +0000
Message-ID: <400299.patch.aa482e24d23b@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/aa482e24d23b30db6f50a442aa87d5bbe8a035d5
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 3783782d6b48..790373b38f9f 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -49,8 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     kissat.lib
   ];
 
-  preConfigure = "export PKG_CONFIG_PATH=${kissatPkgConfig}/lib/pkgconfig:$PKG_CONFIG_PATH";
-
   mesonFlags = [
     # note: the default value for default_library fails to link dynamic dependencies
     # but setting it to shared works even in pkgsStatic
