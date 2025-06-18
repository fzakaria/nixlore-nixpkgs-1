From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Wed, 18 Jun 2025 19:23:04 +0000
Message-ID: <409005.rc2155342492@nixpkgs.nixlore.dev>
In-Reply-To: <409005.rc2097527416@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev> <409005.rc2097527416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#discussion_r2155342492
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -389,15 +389,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
> -    # the source code (see postPatch).
>      + optionalString (!headless && !enableHardening) ''
>        wrapQtApp $out/libexec/virtualbox/VirtualBoxVM \
> -         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
> +         --prefix LD_LIBRARY_PATH : "${
> +           lib.makeLibraryPath [
> +             libGL

Okay, on top of this PR (dbe1d06756992239fbbd2027ad1d6cfcef31280b as of now) I have also applied the following patch (locally):

```patch
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 4d0316adf741..64f6256e2748 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -50,7 +50,6 @@
   open-watcom-bin,
   makeself,
   perl,
-  vulkan-loader,
   javaBindings ? true,
   jdk, # Almost doesn't affect closure size
   pythonBindings ? false,
@@ -267,6 +266,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i -e 's|/sbin/ifconfig|${nettools}/bin/ifconfig|' \
       src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
+      substituteInPlace src/VBox/Devices/Graphics/DevVGA-SVGA3d-glLdr.cpp \
+        --replace-fail '"libGL.so.1"' '"${libGL}/lib/libGL.so.1"'
   '';

   # first line: ugly hack, and it isn't yet clear why it's a problem
@@ -394,13 +395,7 @@ stdenv.mkDerivation (finalAttrs: {
       wrapQtApp $out/bin/VirtualBox
     ''
     + optionalString (!headless && !enableHardening) ''
-      wrapQtApp $out/libexec/virtualbox/VirtualBoxVM \
-         --prefix LD_LIBRARY_PATH : "${
-           lib.makeLibraryPath [
-             libGL
-             vulkan-loader
-           ]
-         }"
+      wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
     '';

   passthru = {
```
The patch removes vulkan-loader completely. I'll reference this patch as commit 1b44f0a01 (that's what I have locally).
I also am currently running 25.05 at fd487183437963a59ba763c0cc4f27e3447dd6dd. Thus, I tried 6 configurations: the 3 mentioned commits x `enableHardning=false|true`.

In all 3 `enableHardning=true` scenarios, the output of `$(dirname $(dirname $(readlink $(which VirtualBox))))/libexec/virtualbox/VirtualBoxVM --startvm "my-vm-name"`

was

```
VirtualBoxVM: Error -10 in SUPR3HardenedMain!
VirtualBoxVM: Effective UID is not root (euid=1000 egid=100 uid=1000 gid=100)

VirtualBoxVM: Tip! It may help to reinstall VirtualBox.
```

So I was unable to enable Hardening, no matter what I had at disposal.

For both dbe1d06 and 1b44f0a01 (with `enableHardning=false`), it works as expected (i.e. VM launches, no libGL error, no vulkan error, sway starts).
This confirms my previous comment: I am unable to reproduce the aforemention missing-vulkan-libraryr-error at this point.
I searched for vulkan-related issues like so:
```bash
  # > grep -i vulkan VBox.log
  # 00:00:01.866046 Vulkan: Found vkGetInstanceProcAddr in libvulkan.so @ 0x7f65739b7df0
  # 00:00:01.951491 Vulkan 1.1
  # 00:00:01.951491 Vulkan 1.2
  # 00:00:01.951493   vulkanMemoryModel                      : 1
  # 00:00:01.951522 Vulkan 1.3
```

Finally, as expected, using the vanillal VirtualBox package (i.e. fd487183437963a59ba763c0cc4f27e3447dd6dd) with `enableHardning=false` launches the VM but causes a black screen when GUI should launch with a blinking cursor top left. The log says `rtldrNativeLoad: dlopen('libGL.so.1', RTLD_NOW | RTLD_LOCAL) failed: libGL.so.1: cannot open shared object file: No such file or directory`

It took me some time to gather the above information because I had all sorts of issues.
Besides long compilation times, I was still running 24.11 which caused non-matching-QT warnings/errors (`qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""`, `Cannot mix incompatible Qt library (6.8.1) with this library (6.9.0)`) that I wanted to rule out. I thus switched to 25.05. I also had to unload kernel modules (`sudo modprobe -r kvm_intel kvm`), otherwise Virtualbox would report "VirtualBox can't operate in VMX root mode. Please disable the KVM kernel extension, recompile your kernel and reboot (VERR_VMX_IN_VMX_ROOT_MODE)."
And of course, pinning differing flake inputs at different commits and enalbing/disabling the usage of a custom VirtualBox package in the config is a good source for confusion.
