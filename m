From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] zfs_2_1: init at 2.1.13
Date: Thu, 30 Nov 2023 21:51:32 +0000
Message-ID: <270117.r1758518809@nixpkgs.nixlore.dev>
In-Reply-To: <270117@nixpkgs.nixlore.dev>
References: <270117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270117#pullrequestreview-1758518809
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this live.

Before I was seeing hundreds of write errors. (https://github.com/openzfs/zfs/issues/15533)

After switching to this branch and adding this to my config everything is fine:

```nix
boot.zfs.package = pkgs.zfs_2_1;
boot.zfs.modulePackage = config.boot.kernelPackages.zfs_2_1;
```

Thank you @RaitoBezarius!

Reviewed-by: newAM <newAM@users.noreply.github.com>
