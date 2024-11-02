From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/systems: Fixup review comments
Date: Sat, 02 Nov 2024 03:59:41 +0000
Message-ID: <353050.patch.b625f048138d@nixpkgs.nixlore.dev>
In-Reply-To: <353050@nixpkgs.nixlore.dev>
References: <353050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353050/commits/b625f048138d1d4cb6ec879fc292f0c9508e2835
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix  | 2 +-
 lib/systems/examples.nix | 1 -
 lib/systems/inspect.nix  | 2 +-
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 63cf01fb4163..8a55613850a2 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -116,7 +116,7 @@ in {
   redox         = filterDoubles predicates.isRedox;
   windows       = filterDoubles predicates.isWindows;
   genode        = filterDoubles predicates.isGenode;
-  uefi          = filterDoubles predicates.isEfiEnvironment;
+  uefi          = filterDoubles predicates.isUefi;
 
   embedded      = filterDoubles predicates.isNone;
 }
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 7cefbcbf6b26..084fbb69cc2c 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -321,7 +321,6 @@ rec {
     linker = "lld";
   };
 
-
   aarch64-unknown-uefi = {
     config = "aarch64-unknown-uefi";
     libc = null;
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 072ab40979df..f26958aabee2 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -114,7 +114,7 @@ rec {
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
-    isEfiEnvironment = [
+    isUefi = [
       { kernel = kernels.uefi; }
     ];
 
