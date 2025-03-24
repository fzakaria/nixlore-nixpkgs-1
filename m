From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Mon, 24 Mar 2025 21:03:53 +0000
Message-ID: <383256.rc2010923326@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2010923326
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -154,9 +237,10 @@ const uniqueBy = (arr, callback) => {
>  
>  const prefetchYarnDeps = async (lockContents, verbose) => {
>  	const lockData = lockfile.parse(lockContents)
> +	const proxyAddr = getProxyUrl();
>  	await performParallel(
>  		uniqueBy(Object.entries(lockData.object), ([_, value]) => value.resolved)
> -		.map(([key, value]) => () => downloadPkg({ key, ...value }, verbose))
> +			.map(([key, value]) => () => downloadPkg({ key, ...value }, verbose, proxyAddr))

In general, there are way to many functions changing signature. The proxy URL can be retrieved inside `downloadFileHttps`, which you forgot to fully rename.
