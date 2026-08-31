From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Mon, 31 Aug 2026 10:37:03 +0000
Message-ID: <363068.c5477126532@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5477126532
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ZFS users:

I've been fighting random lockups and general sluggishness for a while. The best way to reproduce it that me and @ElvishJerricco  found was PrismLauncher. Opening it, clicking on the "Settings" button, then closing the window would take take 10 seconds on a system with 2 1tb HDDs in raid1 + l2arc and slog on an NVME SSD. We concluded that the reason why PrismLauncher was slow as hell is due to https://github.com/openzfs/zfs/issues/13446 which also manifests with flatpak (https://github.com/openzfs/zfs/issues/11140) and was originally introduced in https://github.com/openzfs/zfs/pull/4276. 

@robn provided a patch which disables `O_TMPFILE` on ZFS, which you can apply on NixOS like so (don't forget to adapt to your specific kernel version, ZFS version and patch file location):

```nix
  {
      boot = {
        kernelPackages = pkgs.linuxKernel.packages.linux_6_18;
        zfs = {
          modulePackage = pkgs.linuxKernel.packages.linux_6_18.zfs_2_4.overrideAttrs (old: {
            patches =
              old.patches
              ++ [
                ./zfs-disable-tmpfile.patch
              ];
          });
          package = pkgs.zfs_2_4.overrideAttrs (old: {
            patches =
              old.patches
              ++ [
                ./zfs-disable-tmpfile.patch
              ];
          });
        };
      };
  }
```

with the above applied, PrismLauncher settings menu closes instantly, KDE boots in 5 seconds not 20 and krunner is also instant. There is a slight freeze during `switch-to-configuration` still, but it also went from very noticeable to barely perceptible.

The patch provided by robn applies cleanly to master (i think), for 2.4.3 you need [zfs-disable-tmpfile.patch](https://github.com/user-attachments/files/31640853/zfs-disable-tmpfile.patch). Both patches should be safe as they merely disable a feature, which the VFS will work around if not available, or will return not supported to userspace if it cannot.
