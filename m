From: "usertam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] freeimage: drop autoSignDarwinBinariesHook
Date: Tue, 31 Dec 2024 20:02:02 +0000
Message-ID: <369766.patch.208ebbec206f@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766/commits/208ebbec206f69dda45027201c9e1562e23da049
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freeimage/default.nix | 5 +----
 pkgs/top-level/all-packages.nix                  | 4 +---
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
index f45648a5cccb..111bc6fb4970 100644
--- a/pkgs/development/libraries/freeimage/default.nix
+++ b/pkgs/development/libraries/freeimage/default.nix
@@ -14,7 +14,6 @@
   jxrlib,
   pkg-config,
   fixDarwinDylibNames,
-  autoSignDarwinBinariesHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -72,10 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools
       fixDarwinDylibNames
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      autoSignDarwinBinariesHook
     ];
+
   buildInputs = [
     libtiff
     libtiff.dev_private
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c69e89c67938..693cc1723008 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8964,9 +8964,7 @@ with pkgs;
   fplll = callPackage ../development/libraries/fplll { };
   fplll_20160331 = callPackage ../development/libraries/fplll/20160331.nix { };
 
-  freeimage = callPackage ../development/libraries/freeimage {
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
+  freeimage = callPackage ../development/libraries/freeimage { };
 
   freeipa = callPackage ../os-specific/linux/freeipa {
     kerberos = krb5.override {
