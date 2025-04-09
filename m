From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] haskellPackages.chimera: fix build
Date: Wed, 09 Apr 2025 19:22:40 +0000
Message-ID: <397451.patch.a01c40f8fba3@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/a01c40f8fba37d775237ab3a577dbc0c0c570b61
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d5442ddf7d23..6dc4fe95fccc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2974,6 +2974,11 @@ self: super:
   hw-int =
     assert super.hw-int.version == "0.0.2.0";
     doJailbreak super.hw-int;
+
+  # 2025-04-09: jailbreak to allow tasty-quickcheck >= 0.11
+  chimera =
+    assert super.chimera.version == "0.4.1.0";
+    doJailbreak super.chimera;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
