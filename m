From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] niri: remove XDG_RUNTIME_DIR in check phase
Date: Mon, 03 Mar 2025 09:19:26 +0000
Message-ID: <386652.patch.b267ca545479@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/b267ca545479703dc135d44a19bcce0bfd418b7e
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no longer necessary:
https://github.com/YaLTeR/niri/commit/0226d9aec2fabc215c1bff8f7d37260370b5ad07

(cherry picked from commit 5177d2e4b0805ab48c03dfa0c625cf444208ebdb)
---
 pkgs/by-name/ni/niri/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 9c987599243a..a6bd68774585 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -102,10 +102,6 @@ rustPlatform.buildRustPackage rec {
     );
   };
 
-  preCheck = ''
-    export XDG_RUNTIME_DIR=$(mktemp -d)
-  '';
-
   passthru = {
     providedSessions = [ "niri" ];
     updateScript = nix-update-script { };
