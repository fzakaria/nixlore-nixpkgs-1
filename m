From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Sun, 26 Nov 2023 02:05:50 +0000
Message-ID: <269465.c1826467596@nixpkgs.nixlore.dev>
In-Reply-To: <269465@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#issuecomment-1826467596
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been testing with https://github.com/numinit/nixpkgs/tree/zhammer (managed to repro it in NixOS tests) so we have some hard data to base our decision on.

Summary here: https://github.com/openzfs/zfs/issues/15526#issuecomment-1826196691

Based on these data (10 million is still running) I would recommend 2.2.1 with @robn's patch (https://github.com/openzfs/zfs/pull/15571), but I understand the hesitancy since it is not yet upstreamed. Note that it is still possible to repro with zfs_dmu_offset_next_sync=0, and I have done so in NixOS tests.
