From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Fri, 28 Mar 2025 23:44:13 +0000
Message-ID: <393724.c2762866504@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2762866504
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aha. One thing that pops out is that `rtree_read.constprop.0` only appears on one side. Could it be a compiler optimization is not consistently applied? `-O3` generally seems somewhat controversial, though I'm not aware of any specific reproducibility issues.

WDYT, should we at least test with O2? Though before merging we should probably find some benchmark to gauge whether there's a difference between O2 and O3 in this case.
