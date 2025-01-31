From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave: tweak acceleration flags for better HW support
Date: Fri, 31 Jan 2025 03:14:44 +0000
Message-ID: <378184.patch.5ac182a7c262@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184/commits/5ac182a7c2622a5a522909c394862c2558a410e9
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brave: acceleration flags tweaks for better support
---
 pkgs/by-name/br/brave/make-brave.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 09facb03a83a..9c506291826f 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -148,10 +148,21 @@ let
 
   enableFeatures =
     optionals enableVideoAcceleration [
+      "AcceleratedVideoEncoder"
       "VaapiVideoDecoder"
       "VaapiVideoEncoder"
+      "VaapiIgnoreDriverChecks"
     ]
-    ++ optional enableVulkan "Vulkan";
+    ++ optionals (enableVideoAcceleration && !enableVulkan) [
+      "AcceleratedVideoDecodeLinuxGL"
+    ]
+    # As of right now DefaultANGLEVulkan and VulkanFromANGLE flags have not been set since I am not able to get it working
+    # More information on vulkan:
+    # https://chromium.googlesource.com/chromium/src/+/5482210941a94d70406b8da962426e4faca7fce4/docs/gpu/vaapi.md#vaapi-on-linux-with-vulkan
+    ++ optionals enableVulkan [
+      "VaapiOnNvidiaGPUs"
+      "Vulkan"
+    ];
 
   disableFeatures =
     [ "OutdatedBuildDetector" ] # disable automatic updates
