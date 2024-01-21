From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox VBoxSVGA graphics are disabled / crash depending on hardening
Date: Sun, 21 Jan 2024 23:00:44 +0000
Message-ID: <282717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282717
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm mostly filing this bug report to document what I found.

I have a (partial) fix for the bug, but I'm not going to follow up on it because it ended up that the CNC controller software I wanted to run (bantam tools) didn't work in the VirtualBox VM but *does* work in VMware Player, and VMware Player hardware accel works out of the box.

I know this report is incomplete, but I can't set up the environment to get detailed logs anymore as I've lost the VM in question and it's too much work for what amounted to a lost cause, but since this should be enough breadcrumbs for somebody to follow to save them several hours of work, I figured it was worth it to file.

If you enable VirtualBox (host) with `virtualisation.virtualbox.host.enable` and try to use a VM with the VBoxSVGA graphics adapter (which is their *new* style graphics acceleration which uses Vulkan and DXVK on the host), the graphics adapter will show up as disabled inside Windows (the guest OS) device manager.

The reason for this is that inside the logs for the virtual machine, you'll see that the `VirtualBoxVM` process tries to dlopen `VBoxDxVk.so` but can't find it as it exists inside the nix store. I tried patching the virtualbox derivation to patch the virtualbox source to load the `VBoxDxVk.so` file inside the store, and though I think I did that correctly I was blocked because of another problem that I've forgotten and lost the logs to, and I didn't follow up on it because by then I had gotten further by disabling hardening.

If you disable hardening with `virtualisation.virtualbox.host.enableHardening = false;` and start a VM with `VBoxSVGA` graphics, the `VirtualBoxVM` process seems to be able to load `VBoxDxVk.so` fine and gets further, but instead of starting up with disabled graphics it instead segfaults with a NULL deref. This turns out to be virtualbox trying to load `libvulkan.so.1` and failing, and handling the failure pretty badly (setting some function pointers to NULL and just truckin' on).

I was able to fix *this* by modifying the virtualbox derivation like so:

```diff
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index ebdf09fd8379..2b3f5dccbe8d 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -3,7 +3,7 @@
 , libpng, glib, lvm2, libXrandr, libXinerama, libopus, qtbase, qtx11extras
 , qttools, qtsvg, qtwayland, pkg-config, which, docbook_xsl, docbook_xml_dtd_43
 , alsa-lib, curl, libvpx, nettools, dbus, substituteAll, gsoap, zlib
-, yasm, glslang
+, yasm, glslang, vulkan-loader
 , linuxPackages
 # If open-watcom-bin is not passed, VirtualBox will fall back to use
 # the shipped alternative sources (assembly).
@@ -225,7 +225,8 @@ in stdenv.mkDerivation {
   # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
   # the source code (see postPatch).
   + optionalString (!headless && !enableHardening) ''
-    wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
+    wrapQtApp $out/libexec/virtualbox/VirtualBoxVM \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
   '';

   passthru = {
```

SO, if you apply the above patch then VBoxSVGA graphics will work correctly *with hardening disabled*. I didn't follow up on how to get everything to work with hardening enabled because the end result was that my CNC software started but had graphics issues that made it unusable. (It works great in VMware Player though!)

Hopefully this at least saves somebody some time if they come across this issue. I can also open a PR with *just* that patch to just fix virtualbox with hardening disabled, but I don't have time really to follow up on it properly and fix it with hardening because I'm not using virtualbox and debugging via rebuilding the virtualbox derivation and restarting virtual machines is very slow and painful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282717
