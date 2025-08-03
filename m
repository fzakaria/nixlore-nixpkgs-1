From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Sun, 03 Aug 2025 18:04:03 +0000
Message-ID: <352399.c3148605825@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-3148605825
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR has dropped support for ZFS on Linux 6.15

What makes you think that? `nix-instantiate --eval -A linuxKernel.packages.linux_6_15.zfs_2_3.meta.broken` shows
`false` on current master.

> I think the value of kernelMaxSupportedMajorMinor should have been 6.16 here:

No, it should be 6.15. The attr is now the actual max supported version (≤) not the next biggest (<).
