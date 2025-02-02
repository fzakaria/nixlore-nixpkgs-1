From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: backport upstream C23 fix
Date: Sun, 02 Feb 2025 11:58:03 +0000
Message-ID: <378578.r2588535577@nixpkgs.nixlore.dev>
In-Reply-To: <378578@nixpkgs.nixlore.dev>
References: <378578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378578#pullrequestreview-2588535577
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested after merging with [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/3a228057f5b619feb3186e986dbe76278d707b6e):

*   Created/modified lots of partitions with `pyparted`.  This isn't `parted`, but `parted` is a dependency of `pyparted`.  So that suggests that the `parted` functionality still works, even when compiled with `enableParallelBuilding`.
*   Shell command `parted --version` works as expected.  That's likely the code that is affected by the new patch.

So, in essence, I tested most of `parted` functionality only indirectly, but those things still seem to work as expected.

`nixpkgs-review` wants to rebuild more that 1000 packages, so I didn't do that.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
