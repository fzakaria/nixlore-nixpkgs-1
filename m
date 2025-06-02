From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] zsteg: hardcode pname
Date: Mon, 02 Jun 2025 15:17:14 +0000
Message-ID: <413258.patch.da3d4c46e6af@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258/commits/da3d4c46e6af35b89392f52b1eb47096ddda766d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsteg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsteg/package.nix b/pkgs/by-name/zs/zsteg/package.nix
index b3e925e8be25..6b41adfe84f9 100644
--- a/pkgs/by-name/zs/zsteg/package.nix
+++ b/pkgs/by-name/zs/zsteg/package.nix
@@ -4,14 +4,14 @@
   bundlerUpdateScript,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "zsteg";
 
   gemdir = ./.;
 
   exes = [ "zsteg" ];
 
-  passthru.updateScript = bundlerUpdateScript pname;
+  passthru.updateScript = bundlerUpdateScript "zsteg";
 
   meta = {
     description = "Detect stegano-hidden data in PNG & BMP";
