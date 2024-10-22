From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.nixos-rebuild-target-host: Explain fix for switch-to-configuration-ng
Date: Tue, 22 Oct 2024 09:30:18 +0000
Message-ID: <350436.patch.df4376d0fd3f@nixpkgs.nixlore.dev>
In-Reply-To: <350436@nixpkgs.nixlore.dev>
References: <350436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350436/commits/df4376d0fd3ffcc8848e40adda3ceeaf6ba1db72
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-rebuild-target-host.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 88a0317656d2..0e4c3e5f3999 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -28,7 +28,8 @@
 
       system.build.privateKey = snakeOilPrivateKey;
       system.build.publicKey = snakeOilPublicKey;
-      # needed to provide STC implementation for target
+      # We don't switch on `deployer`, but we need it to have the dependencies
+      # available, to be picked up by system.includeBuildDependencies above.
       system.switch.enable = true;
     };
 
@@ -61,6 +62,7 @@
           system.build = {
             inherit targetConfig;
           };
+          system.switch.enable = true;
 
           networking.hostName = "target";
         }
