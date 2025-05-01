From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.systems.examples: separate loongarch64 for desktop and embedded variants
Date: Thu, 01 May 2025 02:27:14 +0000
Message-ID: <403201.patch.54e53047bfc8@nixpkgs.nixlore.dev>
In-Reply-To: <403201@nixpkgs.nixlore.dev>
References: <403201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403201/commits/54e53047bfc87dc62779c979198e1025f360fc8b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix  | 10 +++++++++-
 lib/systems/platforms.nix | 15 +++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 7378b3bc5ecb..bfb7a73d547e 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -170,9 +170,17 @@ rec {
     libc = "newlib";
   };
 
-  loongarch64-linux = {
+  # https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#10-operating-system-package-build-requirements
+  loongarch64-linux = lib.recursiveUpdate platforms.loongarch64-multiplatform {
     config = "loongarch64-unknown-linux-gnu";
   };
+  loongarch64-linux-embedded = lib.recursiveUpdate platforms.loongarch64-multiplatform {
+    config = "loongarch64-unknown-linux-gnu";
+    gcc = {
+      arch = "loongarch64";
+      strict-align = true;
+    };
+  };
 
   mmix = {
     config = "mmix-unknown-mmixware";
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 2df6f5d731cf..8e3f3621698b 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -572,6 +572,19 @@ rec {
     };
   };
 
+  loongarch64-multiplatform = {
+    gcc = {
+      # https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#10-operating-system-package-build-requirements
+      arch = "la64v1.0";
+      strict-align = false;
+      # Avoid text sections of large apps exceeding default code model
+      # Will be default behavior in LLVM 21 and hopefully GCC16
+      # https://github.com/loongson-community/discussions/issues/43
+      # https://github.com/llvm/llvm-project/pull/132173
+      cmodel = "medium";
+    };
+  };
+
   # This function takes a minimally-valid "platform" and returns an
   # attrset containing zero or more additional attrs which should be
   # included in the platform in order to further elaborate it.
@@ -607,6 +620,8 @@ rec {
     else if platform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then
       powernv
 
+    else if platform.isLoongArch64 then
+      loongarch64-multiplatform
     else
       { };
 }
