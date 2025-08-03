From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Sun, 03 Aug 2025 18:14:22 +0000
Message-ID: <352399.c3148611002@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-3148611002
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest kernel is now 6.16, perhaps that's the issue?

On master:
```
𑁱 nom build -f . linuxKernel.packages.linux_6_15.zfs_2_3 --print-out-paths
Finished at 14:12:37 after 6s
/nix/store/h3wqx846byvzijr9922wq068gx48alqa-zfs-kernel-2.3.3-6.15.9

𑁱 nom build -f . linuxPackages_latest.zfs_2_3 --print-out-paths
error:
<SNIP>
       error: Package ‘zfs-kernel-2.3.3-6.16’ in /home/adam/git/nixpkgs/pkgs/os-specific/linux/zfs/generic.nix:324 is marked as broken, refusing to evaluate.
```
