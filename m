From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: wrap warp-cli to fix browser opening
Date: Sun, 18 May 2025 10:23:41 +0000
Message-ID: <408323.patch.a55b8b1cf793@nixpkgs.nixlore.dev>
In-Reply-To: <408323@nixpkgs.nixlore.dev>
References: <408323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408323/commits/a55b8b1cf793e26755acaf9069dcc897b7e3724a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 331d67aed22cd6da58b0202136b342fec6d76666)
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 2ec69044edfa..c3b2ab00ca05 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -107,6 +107,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/warp-svc --prefix PATH : ${lib.makeBinPath [ nftables ]}
+    wrapProgram $out/bin/warp-cli --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}
   '';
 
   doInstallCheck = true;
