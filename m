From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hickory-dns: use finalAttrs pattern
Date: Mon, 24 Feb 2025 11:28:13 +0000
Message-ID: <384741.patch.04b4e14e28f9@nixpkgs.nixlore.dev>
In-Reply-To: <384741@nixpkgs.nixlore.dev>
References: <384741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384741/commits/04b4e14e28f9cbdcaac496dce743f30eb0a23246
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 11e71752bae8..18f5e033c648 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -7,14 +7,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hickory-dns";
   version = "0.25.0-alpha.5";
 
   src = fetchFromGitHub {
     owner = "hickory-dns";
     repo = "hickory-dns";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-dbtdTvwm1DiV/nQzTAZJ7CD5raId9+bGNLrS88OocxI=";
   };
 
@@ -46,4 +46,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "hickory-dns";
   };
-}
+})
