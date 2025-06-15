From: "HyunggyuJang" <murasakipurplez5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngpaste: fix binary output path
Date: Sun, 15 Jun 2025 03:16:48 +0000
Message-ID: <416855.patch.6b67b6aca16b@nixpkgs.nixlore.dev>
In-Reply-To: <416855@nixpkgs.nixlore.dev>
References: <416855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416855/commits/6b67b6aca16bfd6b0254515fc976b9e04ead6a81
X-GitHub-Login: HyunggyuJang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngpaste/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pngpaste/package.nix b/pkgs/by-name/pn/pngpaste/package.nix
index 53ef54ea5099..9600a1590154 100644
--- a/pkgs/by-name/pn/pngpaste/package.nix
+++ b/pkgs/by-name/pn/pngpaste/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm555 pngpaste $out/bin
+    install -Dm555 pngpaste -t $out/bin
     runHook postInstall
   '';
 
