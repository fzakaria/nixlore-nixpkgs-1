From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] initrd/zfs: import from /dev/disk/by-uuid/
Date: Fri, 27 Oct 2023 01:06:14 +0000
Message-ID: <263662.r1700852381@nixpkgs.nixlore.dev>
In-Reply-To: <263662@nixpkgs.nixlore.dev>
References: <263662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263662#pullrequestreview-1700852381
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a non-starter and I suggest that this simply be closed. Devices in a ZFS pool all share a UUID, so there will only ever be a single link in `/dev/disk/by-uuid` for a ZFS pool, which will point to an arbitrary one of the pool's devices (probably determined by race condition). So `-d /dev/disk/by-uuid` simply *does not work* for pools with more than one device, because it will only see the one device.
