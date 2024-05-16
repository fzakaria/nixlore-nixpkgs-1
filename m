From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kdeconnect: don't install `sshfs`
Date: Thu, 16 May 2024 19:50:02 +0000
Message-ID: <312292.patch.a765cd4a7019@nixpkgs.nixlore.dev>
In-Reply-To: <312292@nixpkgs.nixlore.dev>
References: <312292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312292/commits/a765cd4a701923ea2e3d7b71914f950516f10727
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/311269 - it's now hardcoded
---
 nixos/modules/programs/kdeconnect.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
index dbdff1e447c5..76bba4010308 100644
--- a/nixos/modules/programs/kdeconnect.nix
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -21,7 +21,6 @@
       lib.mkIf cfg.enable {
         environment.systemPackages = [
           cfg.package
-          pkgs.sshfs
         ];
         networking.firewall = rec {
           allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
