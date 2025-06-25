From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 05:35:31 +0000
Message-ID: <419473.c3003392723@nixpkgs.nixlore.dev>
In-Reply-To: <419473@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#issuecomment-3003392723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the device that ends up being mounted ends up being a drive in `/dev/disk/by-uuid/`. this appears once one of the constituent disks has gotten probed, so by the time a mount is attempted the other disks may not have been probed yet, or are in the process of being probed (causing the error). the unlock script *is* correctly ordered to that for single-disk fses.

Is there an alternative to systemd-udev-settle that waits for all disks to be probed that isn’t deprecated?
