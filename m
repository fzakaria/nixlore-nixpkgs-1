From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Sat, 25 Nov 2023 11:32:35 +0000
Message-ID: <269465.c1826286996@nixpkgs.nixlore.dev>
In-Reply-To: <269465@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#issuecomment-1826286996
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there are two things that need fixing:

1) A data corruption issue: _should_ be fixed by https://github.com/openzfs/zfs/pull/15571
2) A write error issue in v2.2.1 (only), offending commit is identified here, reverting it fixes it: https://github.com/openzfs/zfs/issues/15533#issuecomment-1823227167

As we now know block cloning doesn't appear to be the root cause for the corruption issue (https://github.com/openzfs/zfs/issues/15526#issuecomment-1825741916) - so I think we should be fine with just the patch for (1). The _zfsUnstable_ part of the PR is still affected by (2).

I think we should be able to converge to a single proposal, having the discussion split among two PRs is a bit awkward. Can we close one?

I feel updating to v2.2.1 and cherry picking the fix + revert makes the most sense. Or wait for upstream to release, though it would be nice to have a version of ZFS that doesn't eat data when NixOS 23.11 is released...

For reference, the upstream issues:
- https://github.com/openzfs/zfs/issues/15526
- https://github.com/openzfs/zfs/issues/15533
