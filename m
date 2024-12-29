From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {luaPackages,vimPlugins}: update on 2024-12-28
Date: Sun, 29 Dec 2024 16:13:31 +0000
Message-ID: <368843.c2564770782@nixpkgs.nixlore.dev>
In-Reply-To: <368843@nixpkgs.nixlore.dev>
References: <368843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368843#issuecomment-2564770782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering the slowness of staging cycles, by the time those updates would reach master, the plugins would already be lagging a lot.

Note that it gets slower also by people merging such changes; you get there sooner at the expense of other PRs getting there slower.  Our build farm is still mainly limited by rebuild count, not their complexity.   (that can be surprising, I know, as it differs from what people experience locally)

I see roughly one step per second in our metrics.  This PR is 8k in total with additional 4k of "cached jobs", so I'd estimate that as 3&ndash;4h delay for the farm.  Nothing terrible, but not negligible either.
