From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet-server: set correct mainProgram
Date: Wed, 19 Mar 2025 20:09:55 +0000
Message-ID: <391366.patch.894f30ecbfbb@nixpkgs.nixlore.dev>
In-Reply-To: <391366@nixpkgs.nixlore.dev>
References: <391366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391366/commits/894f30ecbfbb4738ab67a3726368cbf2d7630084
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/dd/ddnet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index f3617d3bb790..9f4ad6d0c392 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -137,6 +137,6 @@ stdenv.mkDerivation rec {
       Scrumplex
       sirseruju
     ];
-    mainProgram = "DDNet";
+    mainProgram = "DDNet${lib.optionalString (!buildClient) "-Server"}";
   };
 }
