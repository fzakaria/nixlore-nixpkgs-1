From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Drop netpbm as a nixos-test-driver dependency
Date: Thu, 20 Mar 2025 12:41:02 +0000
Message-ID: <391555.patch.d830e9c3b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <391555@nixpkgs.nixlore.dev>
References: <391555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391555/commits/d830e9c3b8c286418d036d6f40ba2021c1fb9d25
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken, and we don't even seem to use it any more.
---
 nixos/lib/test-driver/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index f22744806d48..b63b49cdc291 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -5,7 +5,6 @@
   qemu_pkg ? qemu_test,
   coreutils,
   imagemagick_light,
-  netpbm,
   qemu_test,
   socat,
   ruff,
@@ -37,7 +36,6 @@ python3Packages.buildPythonApplication {
   propagatedBuildInputs =
     [
       coreutils
-      netpbm
       qemu_pkg
       socat
       vde2
