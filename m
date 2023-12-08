From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gamemode: add updateScript
Date: Fri, 08 Dec 2023 15:58:43 +0000
Message-ID: <272943.patch.d209e9900cd8@nixpkgs.nixlore.dev>
In-Reply-To: <272943@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943/commits/d209e9900cd8cdefd7890b8bd04aa3ced8fb2279
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/gamemode/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
index 84d856c49ff5..9d2d3f7c6a3e 100644
--- a/pkgs/tools/games/gamemode/default.nix
+++ b/pkgs/tools/games/gamemode/default.nix
@@ -14,6 +14,7 @@
 , findutils
 , gawk
 , procps
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -100,6 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
       ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Optimise Linux system performance on demand";
     homepage = "https://github.com/FeralInteractive/GameMode";
