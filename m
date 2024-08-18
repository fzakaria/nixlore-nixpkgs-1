From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTest.nix-upgrade: try to garbage collect with old nix
Date: Sun, 18 Aug 2024 20:02:40 +0000
Message-ID: <335672.patch.33b5aab88f60@nixpkgs.nixlore.dev>
In-Reply-To: <335672@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672/commits/33b5aab88f6084ca14b3884ef533f54fdb043796
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nix/upgrade.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/nix/upgrade.nix b/nixos/tests/nix/upgrade.nix
index 45d218202c37..c55441586b32 100644
--- a/nixos/tests/nix/upgrade.nix
+++ b/nixos/tests/nix/upgrade.nix
@@ -101,5 +101,8 @@ pkgs.testers.nixosTest {
 
     with subtest("nix-build-with-new-daemon"):
         machine.succeed("runuser -u alice -- nix build --expr 'derivation {name =\"test-new\"; system = \"${pkgs.system}\";builder = \"/bin/sh\"; args = [\"-c\" \"echo test > $out\"];}' --print-out-paths")
+
+    with subtest("nix-collect-garbage-with-old-nix"):
+        machine.succeed("${nixVersions.stable}/bin/nix-collect-garbage")
   '';
 }
