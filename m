From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lnav: add updateScript
Date: Sat, 23 Nov 2024 18:11:11 +0000
Message-ID: <358526.patch.b252108ef1ee@nixpkgs.nixlore.dev>
In-Reply-To: <358526@nixpkgs.nixlore.dev>
References: <358526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358526/commits/b252108ef1ee1a7dc02999012e7937af1d5b1e3f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 494f142f79c3951d5150aa35e75a006079aa35c2)
---
 pkgs/by-name/ln/lnav/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 55148ad29b91..dbfaddc26d66 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -11,6 +11,7 @@
 , automake
 , curl
 , buildPackages
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -47,6 +48,8 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://github.com/tstack/lnav";
     description = "Logfile Navigator";
