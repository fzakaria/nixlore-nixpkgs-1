From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-session: fix XDG desktop portal binary location
Date: Wed, 25 Jun 2025 16:08:17 +0000
Message-ID: <419948.patch.6e43f0037484@nixpkgs.nixlore.dev>
In-Reply-To: <419948@nixpkgs.nixlore.dev>
References: <419948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419948/commits/6e43f0037484025c107f1160bd4e14f67565d32f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 13116e329ed9..18d553b2f0a9 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    XDP_COSMIC = lib.getExe xdg-desktop-portal-cosmic;
+    XDP_COSMIC = "${xdg-desktop-portal-cosmic}/libexec/xdg-desktop-portal-cosmic";
     ORCA = "orca"; # get orca from $PATH
   };
 
