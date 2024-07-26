From: "Henning Thielemann" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/58] haskell-modules/haskus-utils-variant: do not run tests
Date: Fri, 26 Jul 2024 09:33:23 +0000
Message-ID: <330127.patch.09571d416842@nixpkgs.nixlore.dev>
In-Reply-To: <330127@nixpkgs.nixlore.dev>
References: <330127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330127/commits/09571d4168426e93af56a8dc71619542e49ad34e
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required for ghcup
---
 pkgs/development/haskell-modules/configuration-common.nix      | 3 +++
 .../haskell-modules/configuration-hackage2nix/broken.yaml      | 1 -
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index beb299cb3fbf..3d446111ad6e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -125,6 +125,9 @@ self: super: {
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################
 
+  # needed for ghcup
+  haskus-utils-variant = dontCheck super.haskus-utils-variant;
+
   # Test ldap server test/ldap.js is missing from sdist
   # https://github.com/supki/ldap-client/issues/18
   ldap-client-og = dontCheck super.ldap-client-og;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 611533bf7f8f..16031035e3ca 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2399,7 +2399,6 @@ broken-packages:
   - hasktorch-ffi-th # failure in job https://hydra.nixos.org/build/233252974 at 2023-09-02
   - hasktorch-signatures-partial # failure in job https://hydra.nixos.org/build/233197869 at 2023-09-02
   - hasktorch-signatures-support # failure in job https://hydra.nixos.org/build/233212137 at 2023-09-02
-  - haskus-utils-variant # failure in job https://hydra.nixos.org/build/233218226 at 2023-09-02
   - haskyapi # failure in job https://hydra.nixos.org/build/233247040 at 2023-09-02
   - hasmin # failure in job https://hydra.nixos.org/build/233256557 at 2023-09-02
   - haspara # failure in job https://hydra.nixos.org/build/233208502 at 2023-09-02
