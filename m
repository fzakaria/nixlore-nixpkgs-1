From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Wed, 09 Dec 2026 15:12:48 +0000
Message-ID: <587564.c7555668297@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#issuecomment-7555668297
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209151248.EJz0EzONf7RyEuwNBOIBATz0U8S3kFrg6vZuJ3pXAJ4@z>

Did you encounter an issue without the change regarding the `modules` output? I've been using a NixOS configuration with `CONFIG_MODULES=n` and `pkgs.linuxManualConfig` and it was working (since an unrelated regression recently).

I skimmed the uses of `modules` and it doesn't seem like something would actually break. I see:
- `system.modulesTree` which could be changed but would work even with `out` instead of `modules`,
-  `pkgs/build-support/vm/default.nix` which already seems to assume `CONFIG_MODULES=y` because it uses `/proc/sys/kernel/modprobe`,
- `nixos/lib/make-{single,multi}-disk-zfs-image.nix` which already assume `CONFIG_MODULES=y` for ZFS.
