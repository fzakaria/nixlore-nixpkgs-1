From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] turbo-unwrapped: Fix invalid string escape
Date: Fri, 20 Dec 2024 19:55:36 +0000
Message-ID: <366919.patch.4b2ea4b725fc@nixpkgs.nixlore.dev>
In-Reply-To: <366919@nixpkgs.nixlore.dev>
References: <366919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366919/commits/4b2ea4b725fcce6d9d69a6e56ef7b22e41fe5c7f
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bf626239109203cd714e740c7bd3dfaa708d00a)
---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 36e68b687da2..e91fb9a2603e 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage rec {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "'v(\d+\.\d+\.\d+)'"
+        "'v(\\d+\\.\\d+\\.\\d+)'"
       ];
     };
   };
