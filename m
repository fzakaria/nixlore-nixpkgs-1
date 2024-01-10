From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: set the nixos version suffix to a fixed value
Date: Wed, 10 Jan 2024 11:44:03 +0000
Message-ID: <280015.patch.84d1c5301d1e@nixpkgs.nixlore.dev>
In-Reply-To: <280015@nixpkgs.nixlore.dev>
References: <280015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280015/commits/84d1c5301d1ef77bb40b46bb42b8ada319a9875d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the outPath of the test nodes being different between classical nix and flake-enabled nix builds, so that we don't have to re-run the tests unnecessarily.
---
 nixos/lib/testing/nixos-test-base.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
index 59e6e3843367..f65c4613e260 100644
--- a/nixos/lib/testing/nixos-test-base.nix
+++ b/nixos/lib/testing/nixos-test-base.nix
@@ -17,7 +17,10 @@ in
       # for external modules that test with e.g. testers.nixosTest and rely on that
       # version number.
       config.system.nixos.revision = mkForce "constant-nixos-revision";
-    }
 
+      # Avoid getting different hashes for test runs between classical nix and flake-enabled nix.
+      # For flakes, lib.trivial.versionSuffix gets overridden in flake-version-info.nix.
+      config.system.nixos.versionSuffix = mkForce "-vm-test";
+     }
   ];
 }
