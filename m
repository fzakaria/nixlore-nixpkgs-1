From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sesh: provide fix to nix code such that correct information is printed when running `sesh --version`
Date: Thu, 19 Sep 2024 14:53:13 +0000
Message-ID: <343041.patch.3718f7916159@nixpkgs.nixlore.dev>
In-Reply-To: <343041@nixpkgs.nixlore.dev>
References: <343041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343041/commits/3718f79161594235a53082692daa752a55c2791b
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index cbd5c2b4ef91..3c333e463dbb 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -16,7 +16,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-a45P6yt93l0CnL5mrOotQmE/1r0unjoToXqSJ+spimg=";
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
 
   meta = {
     description = "Smart session manager for the terminal";
