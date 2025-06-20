From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.examples: Split glibc powerpc64 back into 2 ABI options
Date: Fri, 20 Jun 2025 13:27:05 +0000
Message-ID: <418443.patch.2d141b7e1c4a@nixpkgs.nixlore.dev>
In-Reply-To: <418443@nixpkgs.nixlore.dev>
References: <418443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418443/commits/2d141b7e1c4a62c2956a403377f02d812bb8d56c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ELFv1 is the historically better supported one on glibc, ELFv2 seems to have some issues with our toolchain.

Restore the option to pick the ABI with pkgsCross.
---
 lib/systems/examples.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index bfb7a73d547e..e7e5d502ad5d 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -21,9 +21,13 @@ rec {
     config = "powerpc64le-unknown-linux-musl";
   };
 
-  ppc64 = {
+  ppc64-elfv1 = {
+    config = "powerpc64-unknown-linux-gnuabielfv1";
+  };
+  ppc64-elfv2 = {
     config = "powerpc64-unknown-linux-gnuabielfv2";
   };
+  ppc64 = ppc64-elfv2;
   ppc64-musl = {
     config = "powerpc64-unknown-linux-musl";
     gcc = {
