From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] nixosTests.nixops_unstable: Set memorySize to 2G
Date: Wed, 28 Feb 2024 14:27:22 +0000
Message-ID: <292099.patch.76fc2db1f59c@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/76fc2db1f59c526bbfa4cbfb2c2ccddf71f20ca3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give the evaluator some breathing room.
---
 nixos/tests/nixops/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix
index acfe6feee9d1..8477e5059fca 100644
--- a/nixos/tests/nixops/default.nix
+++ b/nixos/tests/nixops/default.nix
@@ -32,6 +32,7 @@ let
           pkgs.hello
           pkgs.figlet
         ];
+        virtualisation.memorySize = 2048;
 
         # TODO: make this efficient, https://github.com/NixOS/nixpkgs/issues/180529
         system.includeBuildDependencies = true;
