From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib/systems: add UEFI triples
Date: Sat, 02 Nov 2024 04:01:31 +0000
Message-ID: <353052.patch.8fd61032b199@nixpkgs.nixlore.dev>
In-Reply-To: <353052@nixpkgs.nixlore.dev>
References: <353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353052/commits/8fd61032b19917ab9d7e00721557ddb68e3f5bc1
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new gnu-config support, we add UEFI system triples and system doubles in nixpkgs.
---
 lib/systems/doubles.nix  |  3 +++
 lib/systems/examples.nix | 26 ++++++++++++++++++++++++++
 lib/systems/inspect.nix  |  4 ++++
 lib/systems/parse.nix    |  3 ++-
 4 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index a753c835c810..bf5eca702acc 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -56,6 +56,9 @@ let
 
     # Windows
     "aarch64-windows" "x86_64-windows" "i686-windows"
+
+    # UEFI
+    "x86_64-uefi" "i686-uefi" "aarch64-uefi"
   ];
 
   allParsed = map parse.mkSystemFromString all;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 223de50f67dd..7cefbcbf6b26 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -303,6 +303,32 @@ rec {
     platform = {};
   };
 
+  #
+  # UEFI
+  #
+
+  x86_64-unknown-uefi = {
+    config = "x86_64-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
+  i686-unknown-uefi = {
+    config = "i686-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
+
+  aarch64-unknown-uefi = {
+    config = "aarch64-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
   #
   # Windows
   #
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ebc7ab366876..072ab40979df 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -114,6 +114,10 @@ rec {
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
+    isEfiEnvironment = [
+      { kernel = kernels.uefi; }
+    ];
+
     isEfi = [
       { cpu = { family = "arm"; version = "6"; }; }
       { cpu = { family = "arm"; version = "7"; }; }
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a2ee288f2c1f..f2338e98e850 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -338,6 +338,7 @@ rec {
     ghcjs    = { execFormat = unknown; families = { }; };
     genode   = { execFormat = elf;     families = { }; };
     mmixware = { execFormat = unknown; families = { }; };
+    uefi     = { execFormat = pe;      families = { }; };
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
@@ -466,7 +467,7 @@ rec {
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
-              elem (elemAt l 2) [ "redox" "mmixware" "ghcjs" "mingw32" ] ||
+              elem (elemAt l 2) [ "redox" "mmixware" "ghcjs" "mingw32" "uefi" ] ||
               hasPrefix "freebsd" (elemAt l 2) ||
               hasPrefix "netbsd" (elemAt l 2) ||
               hasPrefix "openbsd" (elemAt l 2) ||
