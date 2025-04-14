From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] haskellPackages.hw-bits: fix build
Date: Mon, 14 Apr 2025 18:35:08 +0000
Message-ID: <398636.patch.6349849e2ba7@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/6349849e2ba730727f03a0bec0a36584fbaf75d4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a2b57b15819a..e84eaff4ed23 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3052,6 +3052,11 @@ self: super:
   twain =
     assert super.twain.version == "2.2.0.1";
     doJailbreak super.twain;
+
+  # 2025-04-13: jailbreak to allow hedgehog >= 1.5
+  hw-bits =
+    assert super.hw-bits.version == "0.7.2.2";
+    doJailbreak super.hw-bits;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
