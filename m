From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] haskellPackages.finitary: disable stackage incompatible test suite
Date: Thu, 24 Apr 2025 19:01:17 +0000
Message-ID: <401526.patch.7c883d6d09a4@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/7c883d6d09a48280c9bebc98855193776b55f52b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c531b013a4b6..24b9e246404e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3099,6 +3099,9 @@ self: super:
     assert super.crucible.version == "0.7.2";
     doJailbreak super.crucible;
 
+  # Test suite no longer compiles with hspec-hedgehog >= 0.3
+  finitary = dontCheck super.finitary;
+
   # 2025-04-13: jailbreak to allow bytestring >= 0.12, text >= 2.1
   ktx-codec =
     assert super.ktx-codec.version == "0.0.2.1";
