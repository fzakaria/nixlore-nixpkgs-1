From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-tensorflow.nix
Date: Mon, 25 Mar 2024 21:11:11 +0000
Message-ID: <299015.patch.7ae6892774aa@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/7ae6892774aad01a1353aaad736d8d17d2a18c37
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-tensorflow.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
index 634f521e5aa4..ae257904b9da 100644
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ b/pkgs/development/haskell-modules/configuration-tensorflow.nix
@@ -1,6 +1,8 @@
 { pkgs, haskellLib }:
 
-with haskellLib;
+let
+  inherit (haskellLib) doJailbreak overrideCabal;
+in
 
 self: super:
 let
