From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] haskellPackages.what4: disable tests
Date: Wed, 09 Apr 2025 19:22:43 +0000
Message-ID: <397451.patch.bf94167819a9@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/bf94167819a98dcd7feae8297b33bc710fb78b28
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, they need some additional dependencies, but then some of them
still fail in a weird way.

Keeping the test dependencies in place, even if unused, in case somebody
figures this out in the future.
---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 30e9949ee890..a523f4c6c0d7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2984,6 +2984,20 @@ self: super:
   bzlib =
     assert super.bzlib.version == "0.5.2.0";
     doJailbreak super.bzlib;
+
+  what4 = lib.pipe super.what4 [
+    (addTestToolDepends (
+      with pkgs;
+      [
+        cvc4
+        cvc5
+        z3
+      ]
+    ))
+    # 2025-04-09: template_tests still failing with:
+    #   fd:9: hPutBuf: resource vanished (Broken pipe)
+    dontCheck
+  ];
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
