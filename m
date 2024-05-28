From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 16:15:38 +0000
Message-ID: <315176.rc1617576491@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616640931@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616640931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1617576491
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
> @@ -0,0 +1,209 @@
> [...]
> ++	{ "IS4",		'\x1c' },
> ++	{ "GS",			'\x1d' },
> ++	{ "IS3",		'\x1d' },
> ++	{ "RS",			'\x1e' },
> ++	{ "IS2",		'\x1e' },
> ++	{ "US",			'\x1f' },
> ++	{ "IS1",		'\x1f' },
> ++	{ "DEL",		'\x7f' },

Based on my investigation, this doesn't actually impact the building of locales as we currently have it configured, and only adjusts the default charmap, which is used if you don't specify any charmap file at generation time. Diff indicates that there's no actual difference between the locales derivation with or without this patch, so I'm removing it.
