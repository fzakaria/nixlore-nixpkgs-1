From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamemode: update 1.8.2 hash to include an additional commit
Date: Sun, 29 Jun 2025 17:43:06 +0000
Message-ID: <421073.patch.297ed1a686df@nixpkgs.nixlore.dev>
In-Reply-To: <421073@nixpkgs.nixlore.dev>
References: <421073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421073/commits/297ed1a686df98c980557de8eea431ad6a829f96
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When bootstrapping NixOS from source, I found that this package no
longer builds without the cache. A quick diff of the project shows
a one line change that bumps the project version in their meson build

Comparing build outputs old vs. new, only store paths have changed
---
 pkgs/tools/games/gamemode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
index 6c4ff49bdc25..db98dafd58a4 100644
--- a/pkgs/tools/games/gamemode/default.nix
+++ b/pkgs/tools/games/gamemode/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "FeralInteractive";
     repo = "gamemode";
     tag = finalAttrs.version;
-    hash = "sha256-JkDFhFLUHlgD6RKxlxMjrSF2zQ4AWmRUQMLbWYwIZmg=";
+    hash = "sha256-V0rewbSVOGFqJqXyCz4jXpuDM0EfjdkpGPl+WdDwI5I=";
   };
 
   outputs = [
