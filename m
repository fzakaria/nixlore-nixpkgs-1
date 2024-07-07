From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-ethereum: set `meta.mainProgram = "geth"`
Date: Sun, 07 Jul 2024 23:51:06 +0000
Message-ID: <325381.patch.95c5a17c26fa@nixpkgs.nixlore.dev>
In-Reply-To: <325381@nixpkgs.nixlore.dev>
References: <325381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325381/commits/95c5a17c26fa53523da924eae2f95f6a65f263d1
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets `nix run nixpkgs#go-ethereum` do something useful, namely run
geth.
---
 pkgs/applications/blockchains/go-ethereum/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/go-ethereum/default.nix b/pkgs/applications/blockchains/go-ethereum/default.nix
index adf818a52ffd..ec40f92fab37 100644
--- a/pkgs/applications/blockchains/go-ethereum/default.nix
+++ b/pkgs/applications/blockchains/go-ethereum/default.nix
@@ -60,5 +60,6 @@ in buildGoModule rec {
     description = "Official golang implementation of the Ethereum protocol";
     license = with licenses; [ lgpl3Plus gpl3Plus ];
     maintainers = with maintainers; [ RaghavSood ];
+    mainProgram = "geth";
   };
 }
