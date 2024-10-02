From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/testing: Add test name to linting disabled warning
Date: Wed, 02 Oct 2024 17:03:52 +0000
Message-ID: <345975.patch.acfe7d96ee44@nixpkgs.nixlore.dev>
In-Reply-To: <345975@nixpkgs.nixlore.dev>
References: <345975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345975/commits/acfe7d96ee44049dfd84b925dbdd0b2d83754862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/driver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index d4f8e0f0c6e3..4202b1ef31bb 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -36,7 +36,7 @@ let
   pythonizedNames = map pythonizeName nodeHostNames;
   machineNames = map (name: "${name}: Machine;") pythonizedNames;
 
-  withChecks = lib.warnIf config.skipLint "Linting is disabled";
+  withChecks = lib.warnIf config.skipLint "Linting is disabled in NixOS test named ${config.name}";
 
   driver =
     hostPkgs.runCommand "nixos-test-driver-${config.name}"
