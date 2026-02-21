From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 18:24:40 +0000
Message-ID: <376299.rc2836435071@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2836378720@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2836378720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836435071
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -540,6 +540,162 @@ Changes can include workarounds or bug fixes to existing PNPM issues.
> [...]
> +    runHook postBuild
> +  '';
> +}
> +```
> +
> +#### Dealing with CPU/OS specific dependencies {#javascript-bun-oscpu}
> +
> +Some bun dependencies may require OS or CPU architecture specific dependency variations. With the `os` and `cpu` attributes in `fetchDeps`, you can specify which to fetch. By default the fetcher will get all CPU architectures for linux, darwin and freebsd.

The thing is that there is no such default. Bun will by default only pull dependencies for the current system. That makes the output non-deterministic. Also pulling in windows dependencies wouldn't make much sense as these take up a lot of space for nothing. But we also have nixpkgs pkgs that only support one arch or platform. It wouldn't make much sense to also pull in unused code.

These are in essence fetcher parameters and it is expected that the output will change when the input parameters change. 

Other fetchers generally only fetch source code and not binaries and are plotform/os agnostic.
