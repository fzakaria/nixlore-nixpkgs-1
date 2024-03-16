From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] srb2: add startupWMClass to desktop item
Date: Sat, 16 Mar 2024 13:31:20 +0000
Message-ID: <296418.patch.d7f3410393bc@nixpkgs.nixlore.dev>
In-Reply-To: <296418@nixpkgs.nixlore.dev>
References: <296418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296418/commits/d7f3410393bce541b53055d933729c47d621ee2b
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes an issue where the srb2 icon wasn't being used after launching
the application.
---
 pkgs/by-name/sr/srb2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sr/srb2/package.nix b/pkgs/by-name/sr/srb2/package.nix
index 8bde0f0b348d..5f341e73031b 100644
--- a/pkgs/by-name/sr/srb2/package.nix
+++ b/pkgs/by-name/sr/srb2/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
       desktopName = name;
       genericName = name;
       categories = [ "Game" ];
+      startupWMClass = ".srb2-wrapped";
     })
   ];
 
