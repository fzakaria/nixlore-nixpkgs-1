From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sile: mark broken on darwin
Date: Fri, 06 Dec 2024 21:05:51 +0000
Message-ID: <362570.patch.5d029a72b3ac@nixpkgs.nixlore.dev>
In-Reply-To: <362570@nixpkgs.nixlore.dev>
References: <362570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362570/commits/5d029a72b3ac5f013580075ce33027224c406516
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue on upstream since v0.15.6, see:
https://github.com/sile-typesetter/sile/issues/2189
---
 pkgs/by-name/si/sile/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index e3fb2bd1e7f7..8fb9f4e89e0b 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -167,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    broken = stdenv.isDarwin;
     description = "Typesetting system";
     longDescription = ''
       SILE is a typesetting system; its job is to produce beautiful
