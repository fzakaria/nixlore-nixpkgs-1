From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcode-install: remove rec
Date: Sat, 24 May 2025 14:25:46 +0000
Message-ID: <410542.patch.122b29910699@nixpkgs.nixlore.dev>
In-Reply-To: <410542@nixpkgs.nixlore.dev>
References: <410542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410542/commits/122b29910699739ab82cf2e840dd3baa4379521b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcode-install/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcode-install/package.nix b/pkgs/by-name/xc/xcode-install/package.nix
index d9a70d1f2411..a00ee5f3bf42 100644
--- a/pkgs/by-name/xc/xcode-install/package.nix
+++ b/pkgs/by-name/xc/xcode-install/package.nix
@@ -4,12 +4,12 @@
   bundlerUpdateScript,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "xcode-install";
   gemdir = ./.;
   exes = [ "xcversion" ];
 
-  passthru.updateScript = bundlerUpdateScript pname;
+  passthru.updateScript = bundlerUpdateScript "xcode-install";
 
   meta = with lib; {
     description = "Install and update your Xcodes automatically";
