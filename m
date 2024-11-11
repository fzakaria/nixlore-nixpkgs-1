From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: 256.6 -> 256.7"
Date: Mon, 11 Nov 2024 22:19:17 +0000
Message-ID: <355284.c2469183600@nixpkgs.nixlore.dev>
In-Reply-To: <355284@nixpkgs.nixlore.dev>
References: <355284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355284#issuecomment-2469183600
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides my Macbook (which cannot run stock NixOS) I only have a common x86 machine available to test, where the release works fine.

Besides the page size problem, from the discussion in the issue the release should be broken on any platform without physical memory available below the 4G physical address--this is uncommon, but is allowed by the x86-64 spec. @mzyngier mentioned that his Opteron A1100 from 2014 would be broken, but I do not have one on hand to verify (I replied asking him to confirm whether he can reproduce the issue).

The specific problematic commit would be [this one](https://github.com/systemd/systemd/pull/34428/commits/75bfa750dde15f06fb52cf707f15ecae3b5bfd2a); reverting it has been verified by @andre4ik3 to fix the problem.
