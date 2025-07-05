From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lightning-terminal: add nix to passthru.updateScript
Date: Sat, 05 Jul 2025 17:42:02 +0000
Message-ID: <422751.patch.f9f521f25323@nixpkgs.nixlore.dev>
In-Reply-To: <422751@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751/commits/f9f521f25323aff6419841e0a889b60f565ec017
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 5b0441063f8d..99427ae8edef 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -16,6 +16,7 @@
   _experimental-update-script-combinators,
   gitUpdater,
   nurl,
+  nix,
   gitMinimal,
   writeShellScript,
 }:
@@ -137,6 +138,7 @@ buildGoModule rec {
           PATH="${
             lib.makeBinPath [
               gitMinimal
+              nix
               nurl
             ]
           }:$PATH"
