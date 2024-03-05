From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.bittorrent: Fix pkgs scope
Date: Tue, 05 Mar 2024 19:01:03 +0000
Message-ID: <293562.patch.6618ec06ccff@nixpkgs.nixlore.dev>
In-Reply-To: <293562@nixpkgs.nixlore.dev>
References: <293562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293562/commits/6618ec06ccffb5750019735b5a81a6d277b007c5
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bittorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 565e37cf0e56..72e7e5152c06 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -20,7 +20,7 @@ let
   externalTrackerAddress = "80.100.100.3";
 
   download-dir = "/var/lib/transmission/Downloads";
-  transmissionConfig = { ... }: {
+  transmissionConfig = { pkgs, ... }: {
     environment.systemPackages = [ pkgs.transmission_3 ];
     services.transmission = {
       enable = true;
