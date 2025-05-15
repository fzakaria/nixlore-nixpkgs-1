From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty: fix `meta.outputsToInstall`
Date: Thu, 15 May 2025 01:27:18 +0000
Message-ID: <407222.patch.baddcd7228f3@nixpkgs.nixlore.dev>
In-Reply-To: <407222@nixpkgs.nixlore.dev>
References: <407222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407222/commits/baddcd7228f39b263b53556ace346d14ff1e775d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/397822
(cherry picked from commit f4e5e3e54914cc449a68a72b17b3d6159c3eb336)
---
 pkgs/by-name/gh/ghostty/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 795f765d6e39..12062de70a45 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -188,9 +188,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     outputsToInstall = [
       "out"
-      "man"
-      "shell_integration"
-      "terminfo"
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     # Issues finding the SDK in the sandbox
