From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] initrd/zfs: import from /dev/disk/by-uuid/
Date: Fri, 27 Oct 2023 12:36:44 +0000
Message-ID: <263662.c1782843978@nixpkgs.nixlore.dev>
In-Reply-To: <263662@nixpkgs.nixlore.dev>
References: <263662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263662#issuecomment-1782843978
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main goal here is to fix NixOS when booted from a VM with virtio disks.

Another solution can be to source multiple directories in the initrd to make sure this use case is covered:

https://github.com/NixOS/nixpkgs/blob/aa1d17f167d2e6c57699571bc103477d297ea19c/nixos/modules/tasks/filesystems/zfs.nix#L84

Even better could be to make `boot.zfs.devNodes` accept a list of Strings and give it a default that covers as many places as needed.
