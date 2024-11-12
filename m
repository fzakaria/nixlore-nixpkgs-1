From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcast-client: correct mainProgram
Date: Tue, 12 Nov 2024 17:21:41 +0000
Message-ID: <355474.patch.b6b55a99c1ef@nixpkgs.nixlore.dev>
In-Reply-To: <355474@nixpkgs.nixlore.dev>
References: <355474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355474/commits/b6b55a99c1ef7a8e183420c93b664d7795ec6d01
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual executable program is `fcast`, not `fcast-client`.
---
 pkgs/by-name/fc/fcast-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcast-client/package.nix b/pkgs/by-name/fc/fcast-client/package.nix
index 9f9277fed327..bd6cb675a3f4 100644
--- a/pkgs/by-name/fc/fcast-client/package.nix
+++ b/pkgs/by-name/fc/fcast-client/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
       implementations, enabling third-party developers to create their own
       receiver devices or integrate the FCast protocol into their own apps.
     '';
-    mainProgram = "fcast-client";
+    mainProgram = "fcast";
     maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.platforms.linux;
   };
