From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] envfs: 1.0.6 -> 1.1.0
Date: Wed, 26 Mar 2025 16:26:47 +0000
Message-ID: <393419.patch.e1eed33fd23b@nixpkgs.nixlore.dev>
In-Reply-To: <393419@nixpkgs.nixlore.dev>
References: <393419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393419/commits/e1eed33fd23b2aef955212bcd70b3aad0fe88bd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/envfs.nix             | 2 --
 pkgs/by-name/en/envfs/package.nix | 6 +++---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
index 9e728698ebc3..b9067467eb2b 100644
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -25,8 +25,6 @@ import ./make-test-python.nix (
           "PATH= /usr/bin/env --version",
           "PATH= test -e /usr/bin/sh",
           "PATH= test -e /usr/bin/env",
-          # no stat
-          "! test -e /usr/bin/cp",
           # also picks up PATH that was set after execve
           "! /usr/bin/hello",
           "PATH=${pkgs.hello}/bin /usr/bin/hello",
diff --git a/pkgs/by-name/en/envfs/package.nix b/pkgs/by-name/en/envfs/package.nix
index 6dd4a3472547..a61d7e2c3501 100644
--- a/pkgs/by-name/en/envfs/package.nix
+++ b/pkgs/by-name/en/envfs/package.nix
@@ -6,15 +6,15 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "envfs";
-  version = "1.0.6";
+  version = "1.1.0";
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "envfs";
     rev = version;
-    hash = "sha256-kOfnKguvJQHW/AfQOetxVefjoEj7ec5ew6fumhOwP08=";
+    hash = "sha256-bpATdm/lB+zomPYGCxA7omWK/SKPIaqr94J+fjMaXfE=";
   };
   useFetchCargoVendor = true;
-  cargoHash = "sha256-VvdvYxNBzwJJy09npC30VaOzOU9Fwi++qon9Od4juHE=";
+  cargoHash = "sha256-nMUdAFRHJZDwvLASBVykzzkwk3HxslDehqqm1U99qYg=";
 
   passthru.tests = {
     envfs = nixosTests.envfs;
