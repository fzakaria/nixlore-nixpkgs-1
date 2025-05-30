From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-desktop: add darwin to platforms
Date: Fri, 30 May 2025 10:51:20 +0000
Message-ID: <412304.patch.fbb3ffdf9ff2@nixpkgs.nixlore.dev>
In-Reply-To: <412304@nixpkgs.nixlore.dev>
References: <412304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412304/commits/fbb3ffdf9ff2586611ab6f2a790117cb0616b0fc
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs on my darwin aarch64 device
---
 pkgs/by-name/el/element-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 0f8aac729c08..c3496b881e02 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -155,7 +155,7 @@ stdenv.mkDerivation (
       changelog = "https://github.com/element-hq/element-desktop/blob/v${finalAttrs.version}/CHANGELOG.md";
       license = licenses.asl20;
       teams = [ teams.matrix ];
-      inherit (electron.meta) platforms;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
       mainProgram = "element-desktop";
     };
   }
