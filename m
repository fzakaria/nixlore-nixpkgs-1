From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/doc: update the status of Intel Graphics
Date: Tue, 31 Dec 2024 18:15:06 +0000
Message-ID: <369734.patch.9faab2ec5a5b@nixpkgs.nixlore.dev>
In-Reply-To: <369734@nixpkgs.nixlore.dev>
References: <369734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369734/commits/9faab2ec5a5b5b917fa6b366007068e9cce6eb24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xf86-video-intel is now incompatible with the latest Mesa: it may fix
screen tearing, but this is not really worth the other downsides, so we
should stop recommending it.

We recommend `modesetting` unless the GPU is so old to be unsupported,
and mention picom is screen tearing is too bad. Hopefully the next Xorg
release will fix this.

(cherry picked from commit 3faf0171a036aa0e5782fc0b3cf3cfe5b55c8926)
---
 .../manual/configuration/x-windows.chapter.md | 50 +++++++------------
 .../manual/release-notes/rl-2411.section.md   |  3 ++
 2 files changed, 21 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index 362ae5d7e5df..2c77c638ca2d 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -116,48 +116,34 @@ using lightdm for a user `alice`:
 
 ## Intel Graphics drivers {#sec-x11--graphics-cards-intel}
 
-There are two choices for Intel Graphics drivers in X.org: `modesetting`
-(included in the xorg-server itself) and `intel` (provided by the
-package xf86-video-intel).
-
-The default and recommended is `modesetting`. It is a generic driver
-which uses the kernel [mode
-setting](https://en.wikipedia.org/wiki/Mode_setting) (KMS) mechanism. It
+The default and recommended driver for Intel Graphics in X.org is `modesetting`
+(included in the xorg-server package itself).
+This is a generic driver which uses the kernel [mode
+setting](https://en.wikipedia.org/wiki/Mode_setting) (KMS) mechanism, it
 supports Glamor (2D graphics acceleration via OpenGL) and is actively
-maintained but may perform worse in some cases (like in old chipsets).
-
-The second driver, `intel`, is specific to Intel GPUs, but not
-recommended by most distributions: it lacks several modern features (for
-example, it doesn't support Glamor) and the package hasn't been
-officially updated since 2015.
-
-The results vary depending on the hardware, so you may have to try both
-drivers. Use the option
-[](#opt-services.xserver.videoDrivers)
-to set one. The recommended configuration for modern systems is:
+maintained, it may perform worse in some cases (like in old chipsets).
 
-```nix
-{
-  services.xserver.videoDrivers = [ "modesetting" ];
-}
-```
+::: {.note}
+The `modesetting` driver doesn't currently provide a `TearFree` option (this
+will become available in an upcoming X.org release), So, without using a
+compositor (for example, see [](#opt-services.picom.enable)) you will
+experience screen tearing.
+:::
 
-If you experience screen tearing no matter what, this configuration was
-reported to resolve the issue:
+There also used to be a second driver, `intel` (provided by the
+xf86-video-intel package), specific to older Intel iGPUs from generation 2 to
+9.
+This driver hasn't been maintained in years and was removed in NixOS 24.11
+after it stopped working. If you chipset is too old to be supported by
+`modesetting` and have no other choice you may try an unsupported NixOS version
+(reportedly working up to NixOS 24.05) and set
 
 ```nix
 {
   services.xserver.videoDrivers = [ "intel" ];
-  services.xserver.deviceSection = ''
-    Option "DRI" "2"
-    Option "TearFree" "true"
-  '';
 }
 ```
 
-Note that this will likely downgrade the performance compared to
-`modesetting` or `intel` with DRI 3 (default).
-
 ## Proprietary NVIDIA drivers {#sec-x11-graphics-cards-nvidia}
 
 NVIDIA provides a proprietary driver for its graphics cards that has
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 60d11854d85c..b3331a6da79d 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -229,6 +229,9 @@
 
 - The NVIDIA driver no longer defaults to the proprietary kernel module with versions >= 560. You will need to manually set `hardware.nvidia.open` to select the proprietary or open modules.
 
+- The `intel` driver for the X server (`services.xserver.videoDrives = [ "intel" ]`) is no longer functional due to incompatibilities with the latest Mesa version.
+  All users are strongly encouraged to switch to the generic `modesetting` driver (the default one) whenever possible, for more information see the manual chapter on [Intel Graphics](#sec-x11--graphics-cards-intel) and issue [#342763](https://github.com/NixOS/nixpkgs/issues/342763).
+
 - The `(buildPythonPackage { ... }).override` and `(buildPythonPackage { ... }).overrideDerivation` attributes is now deprecated and removed in favour of `overridePythonAttrs` and `lib.overrideDerivation`.
   This change does not affect the override interface of most Python packages, as [`<pkg>.override`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-override) provided by `callPackage` shadows such a locally-defined `override` attribute.
   The `<pkg>.overrideDerivation` attribute of Python packages called with `callPackage` will also remain available after this change.
