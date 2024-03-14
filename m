From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: fix to reserve correct number of inodes
Date: Thu, 14 Mar 2024 13:01:58 +0000
Message-ID: <295874.c1997410550@nixpkgs.nixlore.dev>
In-Reply-To: <295874@nixpkgs.nixlore.dev>
References: <295874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295874#issuecomment-1997410550
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two remarks/question concerning my changes:
* As far as I see the `-N` flag is specific to `mkfs.ext4` and not necessarily supported on other file systems. So my change may cause problems if called for another `${fsType}` than `ext4`. I suppose this should be caught. But then it seems other parts of the automatic storage calculation (e.g., [here](https://github.com/pitkling/nixpkgs/blob/2dbc8f62d8af7a1ab962e4b20d12b25ddcb86ced/nixos/lib/make-disk-image.nix#L351), [here](https://github.com/pitkling/nixpkgs/blob/2dbc8f62d8af7a1ab962e4b20d12b25ddcb86ced/nixos/lib/make-disk-image.nix#L356-L359), or [here](https://github.com/pitkling/nixpkgs/blob/2dbc8f62d8af7a1ab962e4b20d12b25ddcb86ced/nixos/lib/make-disk-image.nix#L376-L381)) are tailored to `ext4`. So is this used only for `ext4` or should the `-N` flag only be added if `${fsType}` is `ext4`?
* Is `nixos/lib/make-disk-image.nix` used only for read-only images that are stored in the nix store? If not, it might be better to set the number of reserved inodes to the maximum of `$requiredInodes` (see my commit) and the default inode number used by `mkfs.ext4` (number of storage size in bytes divided by 16384).
