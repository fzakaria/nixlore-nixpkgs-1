From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] r10k: hardcode pname
Date: Mon, 02 Jun 2025 15:17:17 +0000
Message-ID: <413258.patch.03a36d131f63@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258/commits/03a36d131f63424965143dd6a720e1312d500e88
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r1/r10k/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/r1/r10k/package.nix b/pkgs/by-name/r1/r10k/package.nix
index fc94da7d29b7..5f6ebc43afc5 100644
--- a/pkgs/by-name/r1/r10k/package.nix
+++ b/pkgs/by-name/r1/r10k/package.nix
@@ -10,7 +10,7 @@
   testers,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "r10k";
   gemdir = ./.;
   exes = [ "r10k" ];
@@ -33,7 +33,7 @@ bundlerApp rec {
       package = r10k;
       version = (import ./gemset.nix).r10k.version;
     };
-    updateScript = bundlerUpdateScript pname;
+    updateScript = bundlerUpdateScript "r10k";
   };
 
   meta = {
