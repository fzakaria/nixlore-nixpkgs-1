From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] haskellPackages.sr-extra: fix build
Date: Mon, 14 Apr 2025 18:35:11 +0000
Message-ID: <398636.patch.9715e6fab65c@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/9715e6fab65c1c80c77ba979c1a228141ab34c90
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e044d053a60a..bae474949cd7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3067,6 +3067,22 @@ self: super:
   ktx-codec =
     assert super.ktx-codec.version == "0.0.2.1";
     doJailbreak super.ktx-codec;
+
+  # 2025-04-13: jailbreak to allow template-haskell >= 2.17
+  sr-extra = overrideCabal (drv: {
+    version =
+      assert super.sr-extra.version == "1.88";
+      "1.88-unstable-2025-03-30";
+    # includes https://github.com/seereason/sr-extra/pull/7
+    src = pkgs.fetchFromGitHub {
+      owner = "seereason";
+      repo = "sr-extra";
+      rev = "2b18ced8d07aa8832168971842b20ea49369e4f0";
+      hash = "sha256-jInfHA1xkLjx5PfsgQVzeQIN3OjTUpEz7dpVNOGNo3g=";
+    };
+    editedCabalFile = null;
+    revision = null;
+  }) super.sr-extra;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
