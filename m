From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lpcnetfreedv: provide update script
Date: Fri, 14 Feb 2025 11:32:15 +0000
Message-ID: <382015.patch.ce8a55eb34b8@nixpkgs.nixlore.dev>
In-Reply-To: <382015@nixpkgs.nixlore.dev>
References: <382015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382015/commits/ce8a55eb34b8876dbca588aedba88439da5ca0b3
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpcnetfreedv/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lp/lpcnetfreedv/package.nix b/pkgs/by-name/lp/lpcnetfreedv/package.nix
index ea1815a5731e..50860d1335cd 100644
--- a/pkgs/by-name/lp/lpcnetfreedv/package.nix
+++ b/pkgs/by-name/lp/lpcnetfreedv/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   cmake,
+  nix-update-script,
 }:
 
 let
@@ -31,6 +32,10 @@ stdenv.mkDerivation rec {
     ln -s ${data} build/lpcnet_${dataVersion}.tgz
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     homepage = "https://freedv.org/";
     description = "Experimental Neural Net speech coding for FreeDV";
