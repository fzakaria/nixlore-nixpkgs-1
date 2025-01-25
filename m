From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.warp-systemd: drop jailbreak
Date: Sat, 25 Jan 2025 17:28:45 +0000
Message-ID: <376755.patch.8942e7932533@nixpkgs.nixlore.dev>
In-Reply-To: <376755@nixpkgs.nixlore.dev>
References: <376755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376755/commits/8942e7932533960086a85ca5d1c8b03e65f4c426
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The base bounds have been revisioned on hackage
https://hackage.haskell.org/package/warp-systemd-0.3.0.0/revisions/
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 31b932a47ced..423a4597d21d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3081,9 +3081,6 @@ self: super: {
       sha256 = "1q0n7338rjz7zl6xpw51lljp7xw1gl128s1d5877kfil3fc23npp";
     }) super.http2-client;
 
-    # 2025-01-23: jailbreak to allow base >= 4.17
-    warp-systemd = doJailbreak super.warp-systemd;
-
   yesod-core = appendPatch
     (fetchpatch {
       # Relax dependency constraints,
