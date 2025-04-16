From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.mailman: migrate to runTest
Date: Wed, 16 Apr 2025 11:25:54 +0000
Message-ID: <399172.patch.6856d8da4f8b@nixpkgs.nixlore.dev>
In-Reply-To: <399172@nixpkgs.nixlore.dev>
References: <399172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399172/commits/6856d8da4f8ba5f6914e09e8f2a55d0c9a25a023
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix | 2 +-
 nixos/tests/mailman.nix   | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8e83095a7ded..d55a64246030 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -768,7 +768,7 @@ in
   mailcatcher = runTest ./mailcatcher.nix;
   mailhog = handleTest ./mailhog.nix { };
   mailpit = runTest ./mailpit.nix;
-  mailman = handleTest ./mailman.nix { };
+  mailman = runTest ./mailman.nix;
   man = handleTest ./man.nix { };
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = handleTest ./marytts.nix { };
diff --git a/nixos/tests/mailman.nix b/nixos/tests/mailman.nix
index d4e09148a9dd..c513c1ed29d3 100644
--- a/nixos/tests/mailman.nix
+++ b/nixos/tests/mailman.nix
@@ -1,4 +1,5 @@
-import ./make-test-python.nix {
+{ ... }:
+{
   name = "mailman";
 
   nodes.machine =
