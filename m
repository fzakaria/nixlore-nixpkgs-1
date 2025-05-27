From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.login: Fix eval
Date: Tue, 27 May 2025 14:24:02 +0000
Message-ID: <411421.patch.d09d8ce19544@nixpkgs.nixlore.dev>
In-Reply-To: <411421@nixpkgs.nixlore.dev>
References: <411421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411421/commits/d09d8ce1954414fb11c21b82e18c1fa53f08f265
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 5 ++++-
 nixos/tests/login.nix     | 4 +++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2ba9260afff2..dd1a099ac1f2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -710,7 +710,10 @@ in
   ladybird = runTest ./ladybird.nix;
   languagetool = runTest ./languagetool.nix;
   lanraragi = runTest ./lanraragi.nix;
-  latestKernel.login = handleTest ./login.nix { latestKernel = true; };
+  latestKernel.login = runTest {
+    imports = [ ./login.nix ];
+    _module.args.latestKernel = true;
+  };
   lasuite-docs = runTest ./web-apps/lasuite-docs.nix;
   lavalink = runTest ./lavalink.nix;
   leaps = runTest ./leaps.nix;
diff --git a/nixos/tests/login.nix b/nixos/tests/login.nix
index b5b710215ca2..5703528f69de 100644
--- a/nixos/tests/login.nix
+++ b/nixos/tests/login.nix
@@ -1,10 +1,12 @@
 {
+  lib,
   pkgs,
-  latestKernel ? false,
+  latestKernel,
   ...
 }:
 
 {
+  _module.args.latestKernel = lib.mkDefault false;
   name = "login";
   meta = with pkgs.lib.maintainers; {
     maintainers = [ ];
