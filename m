From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libdovi: use finalAttrs pattern
Date: Fri, 14 Mar 2025 21:44:47 +0000
Message-ID: <389952.patch.3f099c18bfaa@nixpkgs.nixlore.dev>
In-Reply-To: <389952@nixpkgs.nixlore.dev>
References: <389952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389952/commits/3f099c18bfaabd5f2b57404045b731feb7437612
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdovi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index 055c90f7d9c4..0373feb69f14 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -7,13 +7,13 @@
   stdenv,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libdovi";
   version = "3.3.1";
 
   src = fetchCrate {
     pname = "dolby_vision";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-ecd+r0JWZtP/rxt4Y3Cj2TkygXIMy5KZhZpXBwJNPx4=";
   };
 
@@ -49,4 +49,4 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ kranzes ];
   };
-}
+})
