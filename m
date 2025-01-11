From: "spagy" <5479401+spagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build by not erroring on unusued-variable warnings
Date: Sat, 11 Jan 2025 11:32:15 +0000
Message-ID: <372907.patch.78b760443b12@nixpkgs.nixlore.dev>
In-Reply-To: <372907@nixpkgs.nixlore.dev>
References: <372907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372907/commits/78b760443b125d290e03458d1fc971129716b946
X-GitHub-Login: spagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-bjnp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups-bjnp/package.nix b/pkgs/by-name/cu/cups-bjnp/package.nix
index bf842bead912..ba83ae5314bc 100644
--- a/pkgs/by-name/cu/cups-bjnp/package.nix
+++ b/pkgs/by-name/cu/cups-bjnp/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
     "-include stdio.h"
     "-Wno-error=stringop-truncation"
     "-Wno-error=deprecated-declarations"
+    "-Wno-error=unused-variable"
   ];
 
   meta = {
