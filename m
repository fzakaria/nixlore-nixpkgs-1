From: "Niklas Gollenstede" <gollenstede@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] (nixos/)rkvm: take maintainership, set updateScript
Date: Sun, 27 Oct 2024 15:40:01 +0000
Message-ID: <351687.patch.f5d773c6ca58@nixpkgs.nixlore.dev>
In-Reply-To: <351687@nixpkgs.nixlore.dev>
References: <351687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351687/commits/f5d773c6ca58e9c097048a9b3d8de45fd15b9e60
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rkvm.nix | 2 +-
 nixos/tests/rkvm/default.nix         | 6 +++++-
 pkgs/tools/misc/rkvm/default.nix     | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
index ac747253635e..8d962aa8649b 100644
--- a/nixos/modules/services/misc/rkvm.nix
+++ b/nixos/modules/services/misc/rkvm.nix
@@ -7,7 +7,7 @@ let
   toml = pkgs.formats.toml { };
 in
 {
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.NiklasGollenstede ];
 
   options.services.rkvm = {
     enable = mkOption {
diff --git a/nixos/tests/rkvm/default.nix b/nixos/tests/rkvm/default.nix
index 22425948d8bf..045933b0fb01 100644
--- a/nixos/tests/rkvm/default.nix
+++ b/nixos/tests/rkvm/default.nix
@@ -1,4 +1,4 @@
-import ../make-test-python.nix ({ pkgs, ... }:
+import ../make-test-python.nix ({ pkgs, lib, ... }:
 let
   # Generated with
   #
@@ -10,6 +10,10 @@ in
 {
   name = "rkvm";
 
+  meta = {
+    maintainers = [ lib.maintainers.NiklasGollenstede ];
+  };
+
   nodes = {
     server = { pkgs, ... }: {
       imports = [ ../common/user-account.nix ];
diff --git a/pkgs/tools/misc/rkvm/default.nix b/pkgs/tools/misc/rkvm/default.nix
index 4dee8423437b..ce8121634350 100644
--- a/pkgs/tools/misc/rkvm/default.nix
+++ b/pkgs/tools/misc/rkvm/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, nix-update-script
 , rustPlatform
 , pkg-config
 , libevdev
@@ -18,6 +19,7 @@ rustPlatform.buildRustPackage rec {
     rev = version;
     hash = "sha256-pGCoNmGOeV7ND4kcRjlJZbEMnmKQhlCtyjMoWIwVZrM=";
   };
+  passthru.updateScript = nix-update-script { };
 
   cargoHash = "sha256-aq8Ky29jXY0cW5s0E4NDs29DY8RIA0Fvy2R72WPAYsk=";
 
@@ -42,6 +44,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/htrefil/rkvm/releases/tag/${version}";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.NiklasGollenstede ];
   };
 }
