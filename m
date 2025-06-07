From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/35] nixosTests.blocky: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:24:51 +0000
Message-ID: <414711.patch.16e6e7455011@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/16e6e7455011b34eecce49b52554a11e1e63cff2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 2 +-
 nixos/tests/blocky.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3a0ce587a510..1127f485c68c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -260,7 +260,7 @@ in
   bitcoind = runTest ./bitcoind.nix;
   bittorrent = runTest ./bittorrent.nix;
   blockbook-frontend = runTest ./blockbook-frontend.nix;
-  blocky = handleTest ./blocky.nix { };
+  blocky = runTest ./blocky.nix;
   bookstack = runTest ./bookstack.nix;
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
   bootspec = handleTestOn [ "x86_64-linux" ] ./bootspec.nix { };
diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
index bfbd57589a87..a75a210b1581 100644
--- a/nixos/tests/blocky.nix
+++ b/nixos/tests/blocky.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix {
+{
   name = "blocky";
 
   nodes = {
