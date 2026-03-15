From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 15 Mar 2026 03:47:14 +0000
Message-ID: <376299.rc2936201468@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2836378720@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2836378720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2936201468
X-GitHub-Login: eveeifyeve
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

@kuflierl has clear explanation to this problem, Thank you @kuflierl. @pyrox0 You do bring a good point of hey we will have to fetch all the hashes if we start including all of the platforms. But at the same time you will have to do that, because your targeting a specific platform.
