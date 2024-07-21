From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskellPackages.time-compat: Don't run checks on FreeBSD either
Date: Sun, 21 Jul 2024 00:41:20 +0000
Message-ID: <328785.patch.98bda2c87f30@nixpkgs.nixlore.dev>
In-Reply-To: <328785@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785/commits/98bda2c87f30c20636a2735c01d85f2acbaa5f23
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-freebsd.nix     | 15 +++++++++++++++
 pkgs/development/haskell-modules/default.nix      |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/configuration-freebsd.nix

diff --git a/pkgs/development/haskell-modules/configuration-freebsd.nix b/pkgs/development/haskell-modules/configuration-freebsd.nix
new file mode 100644
index 000000000000..1a20d6dea5e9
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-freebsd.nix
@@ -0,0 +1,15 @@
+# FREEBSD-SPECIFIC OVERRIDES FOR THE HASKELL PACKAGE SET IN NIXPKGS
+
+{ pkgs, haskellLib }:
+
+let
+  inherit (pkgs) lib darwin;
+in
+
+with haskellLib;
+
+self: super: ({
+  # this can be removed when we get time-compat v1.9.7
+  # fix: https://github.com/haskellari/time-compat/commit/cb7ab16ee80e28cd2c611e274305d9173b9a0b33
+  time-compat = dontCheck super.time-compat;
+})
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index db247f703052..5590819c2a49 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -9,6 +9,7 @@
 , configurationNix ? import ./configuration-nix.nix
 , configurationArm ? import ./configuration-arm.nix
 , configurationDarwin ? import ./configuration-darwin.nix
+, configurationFreeBSD ? import ./configuration-freebsd.nix
 , configurationJS ? import ./configuration-ghcjs-9.x.nix
 }:
 
@@ -29,6 +30,8 @@ let
     (configurationArm { inherit pkgs haskellLib; })
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (configurationDarwin { inherit pkgs haskellLib; })
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    (configurationFreeBSD { inherit pkgs haskellLib; })
   ] ++ lib.optionals stdenv.hostPlatform.isGhcjs [
     (configurationJS { inherit pkgs haskellLib; })
   ]
