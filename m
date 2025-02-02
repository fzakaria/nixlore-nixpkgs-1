From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix vulkan support
Date: Sun, 02 Feb 2025 23:18:11 +0000
Message-ID: <378184.r2588673930@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184#pullrequestreview-2588673930
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR as is breaks video playback completely for me (AMDGPU on KDE).

Adding `DefaultANGLEVulkan` and `VulkanFromANGLE` to enableFeatures as recommended by [chromium](https://chromium.googlesource.com/chromium/src/+/5482210941a94d70406b8da962426e4faca7fce4/docs/gpu/vaapi.md#vaapi-on-linux-with-vulkan) and [archwiki](https://wiki.archlinux.org/title/Chromium#Vulkan) makes it work again, although still without hardware acceleration. For that I also needed `VaapiIgnoreDriverChecks`.

This is my final patch which makes hardware accelerated video work:
```patch
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
--- a/pkgs/by-name/br/brave/make-brave.nix	(revision 651a413bceb2c417ef951b29ec651ce7f5f85ace)
+++ b/pkgs/by-name/br/brave/make-brave.nix	(date 1738537909289)
@@ -149,10 +149,16 @@
   enableFeatures =
     optionals enableVideoAcceleration [
       "AcceleratedVideoEncoder"
-      "VaapiVideoDecoder"
-      "VaapiVideoEncoder"
+      "VaapiIgnoreDriverChecks"
     ]
-    ++ optional enableVulkan "Vulkan";
+    ++ optionals (enableVideoAcceleration && !enableVulkan) [
+      "AcceleratedVideoDecodeLinuxGL"
+    ]
+    ++ optionals enableVulkan [
+      "Vulkan"
+      "DefaultANGLEVulkan"
+      "VulkanFromANGLE"
+    ];
 
   disableFeatures =
     [ "OutdatedBuildDetector" ] # disable automatic updates
```
![image](https://github.com/user-attachments/assets/c40da708-e05f-492c-91a5-ecbb9346538f)
![image](https://github.com/user-attachments/assets/dff9570a-ed94-48fb-8a7e-4c2d13bdf1d2)

I've also included `AcceleratedVideoDecodeLinuxGL` for when vulkan is disabled, but from my understanding it only works on intel, so someone testing that would be appreciated.
