From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 07 May 2024 19:23:44 +0000
Message-ID: <307528.c2099143504@nixpkgs.nixlore.dev>
In-Reply-To: <307528@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#issuecomment-2099143504
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on [a use-case for this](https://github.com/WilliButz/preservation) it became obvious that ordering `systemd-tmpfiles-setup.service` in the initrd after `initrd-root-fs.target` is not sufficient. When the /sysroot hierarchy consists of more than just a single mount for the rootfs, those other mounts are not considered when tmpfiles is started and so it might happen that tmpfiles starts before or after everything is mounted. This is not helpful when tmpfiles is used to create files inside the sysroot hierarchy.
Because of this I updated the PR to order tmpfiles after `initrd-fs.target`.

Another issue arises from using the default upstream service file in the initrd: [`upstreamWants` from initrd.nix](https://github.com/WilliButz/nixpkgs/blob/systemd-initrd/tmpfiles-settings/nixos/modules/system/boot/systemd/initrd.nix#L75-L77) causes `sysinit.target` to have `systemd-tmpfiles-setup.service` as a (soft) dependency. Also the upstream tmpfiles service contains the ordering `Before=sysinit.target`. While this works fine in stage-2, the issue is that there isn't really anything prepared for tmpfiles to work on when `sysinit.target` is reached in the initrd.
While I'm able to override the ordering (done with the last push), I'm not sure how to remove the dependency introduced by `upstreamWants` for this unit without writing a custom service for systemd-tmpfiles in the initrd.
