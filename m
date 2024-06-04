From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thin-provisioning-tools: test boot configuration
Date: Tue, 04 Jun 2024 03:56:12 +0000
Message-ID: <317088.patch.f2eabc7a8288@nixpkgs.nixlore.dev>
In-Reply-To: <317088@nixpkgs.nixlore.dev>
References: <317088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317088/commits/f2eabc7a8288dec5c8337bb95efafd531f955b1c
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings a test for the condition that triggered bug https://github.com/NixOS/nixpkgs/issues/317018
---
 pkgs/tools/misc/thin-provisioning-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
index f4699a9f37d9..22e449f486d2 100644
--- a/pkgs/tools/misc/thin-provisioning-tools/default.nix
+++ b/pkgs/tools/misc/thin-provisioning-tools/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   passthru.tests = {
-    inherit (nixosTests.lvm2) lvm-thinpool-linux-latest;
+    inherit (nixosTests.lvm2) lvm-thinpool-linux-latest lvm-thinpool-sd-stage-1-linux-latest;
   };
 
   meta = with lib; {
