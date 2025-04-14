From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] haskellPackages.twain: fix build
Date: Mon, 14 Apr 2025 18:35:07 +0000
Message-ID: <398636.patch.04d561105170@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/04d5611051700a9db3eb5aa9eaf2888ffcc0f35f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b16e50844d1f..a2b57b15819a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3047,6 +3047,11 @@ self: super:
   strings =
     assert super.strings.version == "1.1";
     doJailbreak super.strings;
+
+  # 2025-04-13: jailbreak to allow bytestring >= 0.12
+  twain =
+    assert super.twain.version == "2.2.0.1";
+    doJailbreak super.twain;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
