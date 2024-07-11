From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/55] go-ethereum: set `meta.mainProgram = "geth"`
Date: Thu, 11 Jul 2024 15:08:36 +0000
Message-ID: <326331.patch.acbc46c44423@nixpkgs.nixlore.dev>
In-Reply-To: <326331@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331/commits/acbc46c44423514773d7c6ac94ffe5da38ad2cbe
X-GitHub-Login: midischwarz12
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
