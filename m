From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/harmonia: test if extra-allowed-users works
Date: Wed, 06 Dec 2023 11:57:07 +0000
Message-ID: <272458.patch.58d434d6a2bd@nixpkgs.nixlore.dev>
In-Reply-To: <272458@nixpkgs.nixlore.dev>
References: <272458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272458/commits/58d434d6a2bd1d2d73f1e87a53353b0194a0cfb5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 522027049213b69986bd20ac0f2e991873bc5ae2)
---
 nixos/tests/harmonia.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/harmonia.nix b/nixos/tests/harmonia.nix
index 6cf9ad4d2335..a9beac82f8e1 100644
--- a/nixos/tests/harmonia.nix
+++ b/nixos/tests/harmonia.nix
@@ -13,6 +13,9 @@
 
       networking.firewall.allowedTCPPorts = [ 5000 ];
       system.extraDependencies = [ pkgs.emptyFile ];
+
+      # check that extra-allowed-users is effective for harmonia
+      nix.settings.allowed-users = [];
     };
 
     client01 = {
