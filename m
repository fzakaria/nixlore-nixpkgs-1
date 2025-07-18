From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: prefer `/dev/mapper` paths for mounts
Date: Fri, 18 Jul 2025 01:07:35 +0000
Message-ID: <424814.c3086206603@nixpkgs.nixlore.dev>
In-Reply-To: <424814@nixpkgs.nixlore.dev>
References: <424814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424814#issuecomment-3086206603
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well turns out it handles LVM with this change just fine, so we've got nothing to worry about.

> Things could get screwy if you have two drives with the same UUIDs and plugged them in simultaneously.

Oh I should note, while it's true it can make things screwy, it's actually done deliberately in some cases. For instance the multi-device file systems btrfs, zfs, and bcachefs all give the same UUID to each device in their arrays, which is actually helpful. It means you only need to know the UUID, and then once you find *any* disk with that UUID, you can examine it to find the internal IDs of each disk in the array (which is exactly how btrfs and bcachefs do their mounting procedures). Plus this way you can replace drives in such arrays without having to reprogram the UUIDs in your config (which is logically consistent, because the actual array isn't really being replaced; it's just being changed a little).

So I *think* I prefer the fs-links rather than the part-links; it's more semantically relevant to the goal in mind: mounting a file system.
