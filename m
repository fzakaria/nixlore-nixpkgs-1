From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Sat, 29 Mar 2025 17:25:30 +0000
Message-ID: <383256.rc2019876128@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2019876128
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -156,7 +282,7 @@ const prefetchYarnDeps = async (lockContents, verbose) => {
>  	const lockData = lockfile.parse(lockContents)
>  	await performParallel(
>  		uniqueBy(Object.entries(lockData.object), ([_, value]) => value.resolved)
> -		.map(([key, value]) => () => downloadPkg({ key, ...value }, verbose))
> +			.map(([key, value]) => () => downloadPkg({ key, ...value }, verbose))

A white-space diff noise which ideally should be reduced.
