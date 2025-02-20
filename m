From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] linux: use page size
Date: Thu, 20 Feb 2025 21:05:12 +0000
Message-ID: <383756.patch.a05881e6ed58@nixpkgs.nixlore.dev>
In-Reply-To: <383756@nixpkgs.nixlore.dev>
References: <383756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383756/commits/a05881e6ed58222673778609f0992b3d2fa89fee
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/common-config.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0f7606c79b53..5d9340c4486f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1436,7 +1436,23 @@ let
 
         # Enable Intel Turbo Boost Max 3.0
         INTEL_TURBO_MAX_3 = yes;
-      };
+      }
+      //
+        lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux" || stdenv.hostPlatform.isPower)
+          (
+            let
+              key =
+                if stdenv.hostPlatform.isPower then
+                  "PPC"
+                else if stdenv.hostPlatform.isAarch64 then
+                  "ARM64"
+                else
+                  throw "Not supported";
+            in
+            {
+              "${key}_${builtins.toString (stdenv.hostPlatform.pageSize.min / 1024)}K_PAGES" = yes;
+            }
+          );
 
     accel = {
       # Build DRM accelerator devices
