From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] hammer module
Date: Fri, 26 Apr 2024 21:48:57 +0000
Message-ID: <307074.patch.cd46fa342d25@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/cd46fa342d25cd7f4d975cb2e1f1117c47a043d3
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index a8e1a2fd0732..c1aeb27980c6 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -58,9 +58,6 @@ in
     systemd.services.temp-throttle = {
       description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
       wantedBy = [ "basic.target" ];
-      path = [
-        pkgs.bash
-      ];
       serviceConfig = with builtins; {
         ExecStart = "${cfg.package}/bin/temp-throttle -c " +
           toFile "temp-throttle.conf" configFile;
