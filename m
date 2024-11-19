From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-generate-config: observe device label if present
Date: Tue, 19 Nov 2024 08:23:10 +0000
Message-ID: <339995.c2485009233@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995#issuecomment-2485009233
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The choice between various device ID types may be complicated:
- User-specified filesystem or partition labels have some chance of collisions if a “foreign” storage device originally from another machine is connected during boot for some reason (e.g., for data recovery purposes).  UUIDs are safer in that respect.
  - One option to avoid some collisions is to include the hostname in the label; however, some filesystems have severe restrictions on the label size which may interfere with that (e.g., XFS supports at most 12 characters).
- However, if LVM is used, filesystem UUIDs should not be used to identify devices, because LVM supports snapshots, which would appear to have the same UUIDs as the origin filesystems.  Currently `nixos-generate-config` ignores this issue and uses `/dev/disk/by-uuid/*` in preference to `/dev/mapper/*`.
  - Swapping from `/dev/disk/by-uuid/*` to `/dev/mapper/*` could potentially introduce the same increased collision chance as using filesystem or partition labels.  However, LVM volume group names often include the hostname, which partially mitigates the problem, and LVM would also detect duplicate volume group names with different UUIDs and refuse to work until the collision is resolved.
  - Also the `/dev/mapper/*` namespace is not exclusively used by LVM, therefore some extra checks might be needed.
