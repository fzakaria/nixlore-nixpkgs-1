From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Tue, 05 Nov 2024 05:52:17 +0000
Message-ID: <348025.rc1828763605@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1827406731@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1827406731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1828763605
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,15 +169,24 @@ The build will fail if `shellcheck` finds any issues.
>  
>  Checks that the output from running a command contains the specified version string in it as a whole word.
>  
> -NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
> +Note: Given the current limitations of Nixpkgs's tooling and CI, `versionCheckHook` fits better than `testers.testVersion` in most of typical situations.

> [You recognized the limitations of the tooling](https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827418529), at least indirectly:
> 
> > My opinion is that no one should be blamed for not doing something that **our tooling doesn't allow them to easily do**.

I agree that these are "limitations", that also don't allow us to easily run `passthru.tests` of packages automatically etc., but I don't necessarily think that these limitations should be solved at some point. I'd say that calling this a limitation might even be an overstatement, at least for some tools. It'd be very nice if `nixpkgs-review` would have built `passthru.tests` automatically, but I wouldn't say that ofborg is not that well designed. Not only that, even if `nixpkgs-review` would have run it, I'd still claim that `versionCheckHook` is better, because running `nixpkgs-review` is not mandatory, and silent breakages can still rot in your system.
