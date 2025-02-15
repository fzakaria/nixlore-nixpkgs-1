From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glasgow: remove passthru.updateScript
Date: Sat, 15 Feb 2025 16:52:24 +0000
Message-ID: <382355.patch.33b088b7c3c1@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355/commits/33b088b7c3c1d3b7d8fa818e8af4c40ecd6b99af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cannot be updated automatically, as we need to manually update the
commit ID of the latest commit in the `firmware/` subdirectoy.
---
 pkgs/by-name/gl/glasgow/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index 2094b0078281..b453c54e792a 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -6,7 +6,6 @@
   yosys,
   icestorm,
   nextpnr,
-  unstableGitUpdater,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -109,10 +108,6 @@ python3.pkgs.buildPythonApplication rec {
     "${nextpnr}/bin/nextpnr-ice40"
   ];
 
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
   meta = with lib; {
     description = "Software for Glasgow, a digital interface multitool";
     homepage = "https://github.com/GlasgowEmbedded/Glasgow";
