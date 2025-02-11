From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xnec2c: provide update script
Date: Tue, 11 Feb 2025 16:40:42 +0000
Message-ID: <381218.patch.ceb84ba454f3@nixpkgs.nixlore.dev>
In-Reply-To: <381218@nixpkgs.nixlore.dev>
References: <381218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381218/commits/ceb84ba454f3f2562f4fe71e6c22046ac82d3708
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnec2c/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
index ac7d37291269..5daa9c72b5f4 100644
--- a/pkgs/by-name/xn/xnec2c/package.nix
+++ b/pkgs/by-name/xn/xnec2c/package.nix
@@ -9,6 +9,7 @@
   gtk3,
   blas,
   lapack,
+  nix-update-script,
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
@@ -36,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://www.xnec2c.org/";
     description = "Graphical antenna simulation";
