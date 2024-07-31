From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Wed, 31 Jul 2024 18:29:35 +0000
Message-ID: <331315.rc1698938643@nixpkgs.nixlore.dev>
In-Reply-To: <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1698938643
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1362,8 +1363,53 @@ work with any of the [existing hooks](#setup-hooks).
> [...]
> +]
> +```
> +
> +In general you should always use `relaxBuildSystem`, because `removeBuildSystem`
> +will cause silent build errors. However `removeBuildSystem` may
> +still be useful in exceptional cases, and also to remove dependencies wrongly
> +declared by upstream (for example, declaring `pytest` as a build dependency
> +instead of a test dependency).

I think also mentioning `numpy_2` here is a good idea, since they [explicitly reccomend](https://numpy.org/devdocs/dev/depending_on_numpy.html#numpy-2-0-specific-advice) that you add `numpy>=2` to `requires` even when compatible with v1
