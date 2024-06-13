From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: restrict access to dmesg
Date: Thu, 13 Jun 2024 19:41:12 +0000
Message-ID: <316161.c2166637394@nixpkgs.nixlore.dev>
In-Reply-To: <316161@nixpkgs.nixlore.dev>
References: <316161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316161#issuecomment-2166637394
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds good in principle.
> 
> common-config.nix advises:
> 
> ```
> # WARNING/NOTE: whenever you want to add an option here you need to either
> # * mark it as an optional one with `option`,
> # * or make sure it works for all the versions in nixpkgs,
> # * or check for which kernel versions it will work (using kernel
> #   changelog, google or whatever) and mark it with `whenOlder` or
> #   `whenAtLeast`.
> # Then do test your change by building all the kernels (or at least
> # their configs) in Nixpkgs or else you will guarantee lots and lots
> # of pain to users trying to switch to an older kernel because of some
> # hardware problems with a new one.
> ```
> 
> Thoughts on how this applies to this PR?

It is fine, `CONFIG_SECURITY_DMESG_RESTRICT` exists since 2.6.37 and the oldest supported kernel in nixpkgs is 4.19.

> Also, should this PR target `staging` rather than `master`, in light of `rebuild-linux: 2501-5000`?

I will rebase on top of staging, the recent PRs targetting this file were made against `master` and I did not think much about it.
