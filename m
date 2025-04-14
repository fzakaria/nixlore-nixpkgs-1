From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] haskellPackages.ktx-codec: fix build
Date: Mon, 14 Apr 2025 18:35:10 +0000
Message-ID: <398636.patch.d5626f1d8f2a@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/d5626f1d8f2abb1d96f461aeab035aa3c7324e82
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2e5ca46fcb1c..e044d053a60a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3062,6 +3062,11 @@ self: super:
   crucible =
     assert super.crucible.version == "0.7.2";
     doJailbreak super.crucible;
+
+  # 2025-04-13: jailbreak to allow bytestring >= 0.12, text >= 2.1
+  ktx-codec =
+    assert super.ktx-codec.version == "0.0.2.1";
+    doJailbreak super.ktx-codec;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
