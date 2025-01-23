From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] linux/common-config: disable FB_HYPERV when DRM_HYPERV is available
Date: Thu, 23 Jan 2025 11:40:47 +0000
Message-ID: <376083.patch.3ef8df2ca4eb@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/3ef8df2ca4ebb32995d287490dbb2d6db41d46e2
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still for some reason preferred over DRM_HYPERV
despite being objectively worse.

(cherry picked from commit c00e9ebd9d2a931518b2346bf25b7648c49c8344)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f7a567ea7c28..bf6f1040023f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -519,6 +519,8 @@ let
         DRM_I915_GVT_KVMGT = module;
         # Enable Hyper-V Synthetic DRM Driver
         DRM_HYPERV = whenAtLeast "5.14" module;
+        # And disable the legacy framebuffer driver when we have the new one
+        FB_HYPERV = whenAtLeast "5.14" no;
       }
       // lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
         # enable HDMI-CEC on RPi boards
