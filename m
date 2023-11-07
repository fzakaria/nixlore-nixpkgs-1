From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux.kernel: parse and fetch next-MMMMYYYDD kernels
Date: Tue, 07 Nov 2023 09:41:11 +0000
Message-ID: <266027.patch.794832935291@nixpkgs.nixlore.dev>
In-Reply-To: <266027@nixpkgs.nixlore.dev>
References: <266027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266027/commits/794832935291572ba7ce28efb86fb8253aac8750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds support for Linux "nightly" tarballs, which are
available from https://git.kernel.org using the next-MMMMYYYDD
naming convention.

Co-authored-by: chayleaf <chayleaf@pavluk.org>
---
 pkgs/os-specific/linux/kernel/mainline.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/mainline.nix b/pkgs/os-specific/linux/kernel/mainline.nix
index 4e1d5b8a9e87..fec4c639607f 100644
--- a/pkgs/os-specific/linux/kernel/mainline.nix
+++ b/pkgs/os-specific/linux/kernel/mainline.nix
@@ -6,8 +6,13 @@ let
   inherit (thisKernel) version;
 
   src =
-    # testing kernels are a special case because they don't have tarballs on the CDN
-    if branch == "testing"
+    # -next and testing kernels are a special case because they don't have tarballs on the CDN
+    if lib.hasPrefix "next-" branch
+      then fetchzip {
+        url = "https://git.kernel.org/next/linux-next/t/linux-next-${branch}.tar.gz";
+        inherit (thisKernel) hash;
+      }
+    else if branch == "testing"
       then fetchzip {
         url = "https://git.kernel.org/torvalds/t/linux-${version}.tar.gz";
         inherit (thisKernel) hash;
@@ -20,7 +25,10 @@ let
   args' = (builtins.removeAttrs args ["branch"]) // {
     inherit src version;
 
-    modDirVersion = lib.versions.pad 3 version;
+    modDirVersion =
+      lib.versions.pad 3 version
+      + lib.optionalString (lib.hasPrefix "next-" branch)
+        "-${branch}";
     extraMeta.branch = branch;
   } // (args.argsOverride or {});
 in
