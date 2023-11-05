From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1: no longer able to mount multi-device btrfs
Date: Sun, 05 Nov 2023 20:20:18 +0000
Message-ID: <265668.c1793835441@nixpkgs.nixlore.dev>
In-Reply-To: <265668@nixpkgs.nixlore.dev>
References: <265668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265668#issuecomment-1793835441
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect points at seemingly harmless https://github.com/kdave/btrfs-progs/commit/fcd9142b67fe4e73d275b7d854bf58842bbe133a change but I think it has a smoking gun: in changed IOCTL definition:

```diff
--- a/kernel-shared/uapi/btrfs.h
+++ b/kernel-shared/uapi/btrfs.h
@@ -1171,7 +1171,7 @@ enum btrfs_err_code {
                                   struct btrfs_ioctl_vol_args)
 #define BTRFS_IOC_RESIZE _IOW(BTRFS_IOCTL_MAGIC, 3, \
                                   struct btrfs_ioctl_vol_args)
-#define BTRFS_IOC_SCAN_DEV _IOW(BTRFS_IOCTL_MAGIC, 4, \
+#define BTRFS_IOC_SCAN_DEV _IOW(BTRFS_IOCTL_MAGIC, 5, \
                                   struct btrfs_ioctl_vol_args)
 #define BTRFS_IOC_FORGET_DEV _IOW(BTRFS_IOCTL_MAGIC, 5, \
                                   struct btrfs_ioctl_vol_args)
```

I find it extremely fishy that `BTRFS_IOC_SCAN_DEV` is identical to `BTRFS_IOC_FORGET_DEV`. Deleting a device on scanning would do it.

Proposed fix upstream as https://github.com/kdave/btrfs-progs/pull/706.
