From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] haskellPackages.network-control: 0.1.5 -> 0.1.6
Date: Sun, 06 Apr 2025 16:02:47 +0000
Message-ID: <396589.patch.aead5aa51c37@nixpkgs.nixlore.dev>
In-Reply-To: <396589@nixpkgs.nixlore.dev>
References: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589/commits/aead5aa51c37f27887d6bd8b44c1a9b0101cc679
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.1.5 is deprecated and breaks http2's test-suite.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4e3c0f114323..21b26ea88f0a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2964,6 +2964,10 @@ self: super:
 
   # jailbreak to allow deepseq >= 1.5, https://github.com/jumper149/blucontrol/issues/3
   blucontrol = doJailbreak super.blucontrol;
+
+  # Stackage LTS 23.17 has 0.1.5, which was marked deprecated as it was broken.
+  # Can probably be dropped for Stackage LTS >= 23.18
+  network-control = doDistribute self.network-control_0_1_6;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
