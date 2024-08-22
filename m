From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.misc: fix override
Date: Thu, 22 Aug 2024 20:31:41 +0000
Message-ID: <336617.patch.aed80f9c18bc@nixpkgs.nixlore.dev>
In-Reply-To: <336617@nixpkgs.nixlore.dev>
References: <336617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336617/commits/aed80f9c18bcc0a352a8938cf3abb062518e45ed
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This meant that pkgs.lix.passthru.tests.misc never evaluated.

It should be noted that it seems like completely different test
infrastructure is in use on master (25.11), or maybe it is just that the
same test got renamed to nix-misc. Either way, this is busted.
---
 nixos/tests/misc.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 83e0f46be3ec..89a1c2d8ce14 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -12,8 +12,9 @@ let
     # If the attribute is not named 'test'
     # You will break all the universe on the release-*.nix side of things.
     # `discoverTests` relies on `test` existence to perform a `callTest`.
-    test = testMiscFeatures args;
-    passthru.override = args': testsForPackage (args // args');
+    test = testMiscFeatures args // {
+      passthru.override = args': testsForPackage (args // args');
+    };
   };
 
   testMiscFeatures = { nixPackage, ... }: pkgs.testers.nixosTest (
