From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/testing: Add test.onVMHost.currentSystem
Date: Mon, 07 Jul 2025 18:03:00 +0000
Message-ID: <423276.patch.c5fe3aab18f7@nixpkgs.nixlore.dev>
In-Reply-To: <423276@nixpkgs.nixlore.dev>
References: <423276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423276/commits/c5fe3aab18f7c56f23941d11eab78f4dc384a056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/alternate-vm-host.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/alternate-vm-host.nix b/nixos/lib/testing/alternate-vm-host.nix
index 0711afb93426..1333ea7725e0 100644
--- a/nixos/lib/testing/alternate-vm-host.nix
+++ b/nixos/lib/testing/alternate-vm-host.nix
@@ -32,5 +32,9 @@ let
 
 in
 {
-  config.passthru.onVMHost = lib.genAttrs qemuPlatforms useVMPlatform;
+  config.passthru.onVMHost =
+    lib.genAttrs qemuPlatforms useVMPlatform
+    // lib.optionalAttrs (builtins ? currentSystem) {
+      currentSystem = useVMPlatform builtins.currentSystem;
+    };
 }
