From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Mon, 16 Sep 2024 12:29:07 +0000
Message-ID: <341596.c2352780011@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2352780011
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give a more detailed breakdown on how an LTS option would work.

2022/12/12 - kernel 6.1 added to nixpkgs
2023/01/21 - zfs 2.1.8 updated in nixpkgs, adding kernel 6.1 support
2023/02/10 - kernel 6.1 becomes default in nixpkgs

2023/10/30 - kernel 6.6 released and added to nixpkgs
2023/11/26 - zfs 2.2.1 updated in nixpkgs, adding kernel 6.6 support
2024/02/02 - kernel 6.6 becomes default in nixpkgs

This means that during the 6.1 cycle, an option pinning to latest LTS (which does not appear to be actually codified and would likely require changes to the kernel), would get you:

20 days on 6.1 before it became the default
2 months on 6.6 before it became the default

For the rest of the time, an option for tracking latest LTS supported by zfs would provide no benefit over the defaults.

---

For non-LTS users, the current option is definitely much more aggressive and provides larger coverage, but it comes with the downsides listed above.
