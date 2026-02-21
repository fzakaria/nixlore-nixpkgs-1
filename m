From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 17:20:50 +0000
Message-ID: <376299.rc2836378720@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836378720
X-GitHub-Login: pyrox0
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

All other fetchers fetch all dependencies regardless of platform. Is this an option for bun? Making this non-configurable leads to fewer code paths and thus less room for error and bugs to creep in. Also, fetching only specified platforms means if we change some default "blessed" set of platforms, we'd have to regenerate all hashes that depend on that set, whereas fetching all platforms means that hashes won't change in those cases(because they would not exist due to there being no blessed set of platforms we fetch for by default)
