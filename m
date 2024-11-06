From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: add package option
Date: Wed, 06 Nov 2024 21:46:39 +0000
Message-ID: <354090.patch.fcd89e06e3ca@nixpkgs.nixlore.dev>
In-Reply-To: <354090@nixpkgs.nixlore.dev>
References: <354090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354090/commits/fcd89e06e3caceecdafe2263dcd7c0fdaff749a6
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/snapserver.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index c1e5f8cf43e1..189923f0ed96 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -80,6 +80,8 @@ in {
         '';
       };
 
+      package = lib.options.mkPackageOption pkgs "snapcast" { };
+
       listenAddress = lib.mkOption {
         type = lib.types.str;
         default = "::";
@@ -286,7 +288,7 @@ in {
 
       serviceConfig = {
         DynamicUser = true;
-        ExecStart = "${pkgs.snapcast}/bin/snapserver --daemon ${optionString}";
+        ExecStart = "${cfg.package}/bin/snapserver --daemon ${optionString}";
         Type = "forking";
         LimitRTPRIO = 50;
         LimitRTTIME = "infinity";
