From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] haskellPackages.bzlib: fix build
Date: Wed, 09 Apr 2025 19:22:41 +0000
Message-ID: <397451.patch.c98a0729e452@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/c98a0729e4523f5c9c97c324d33a306b89c3abfa
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6dc4fe95fccc..30e9949ee890 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2979,6 +2979,11 @@ self: super:
   chimera =
     assert super.chimera.version == "0.4.1.0";
     doJailbreak super.chimera;
+
+  # 2025-04-09: jailbreak to allow tasty-quickcheck >= 0.11
+  bzlib =
+    assert super.bzlib.version == "0.5.2.0";
+    doJailbreak super.bzlib;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
