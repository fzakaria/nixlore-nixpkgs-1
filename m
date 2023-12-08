From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gamemode: fetch src from refs/tags
Date: Fri, 08 Dec 2023 15:58:41 +0000
Message-ID: <272943.patch.56669c8f5b3c@nixpkgs.nixlore.dev>
In-Reply-To: <272943@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943/commits/56669c8f5b3ce03381c23bd6682f3ce533167a4b
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/gamemode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
index 87879c2d770f..4fc7d9e54f91 100644
--- a/pkgs/tools/games/gamemode/default.nix
+++ b/pkgs/tools/games/gamemode/default.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "FeralInteractive";
-    repo = pname;
-    rev = version;
+    repo = "gamemode";
+    rev = "refs/tags/${finalAttrs.version}";
     sha256 = "sha256-DIFcmWFkoZOklo1keYcCl6n2GJgzWKC8usHFcJmfarU=";
   };
 
