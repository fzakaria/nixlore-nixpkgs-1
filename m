From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchYarnDeps: fix by deduplicating requests
Date: Sat, 07 Sep 2024 21:41:04 +0000
Message-ID: <336784.rc1748975196@nixpkgs.nixlore.dev>
In-Reply-To: <336784.patch.207072fca31e@nixpkgs.nixlore.dev>
References: <336784@nixpkgs.nixlore.dev> <336784.patch.207072fca31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336784#discussion_r1748975196
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -143,8 +143,17 @@ const performParallel = tasks => {
> [...]
> +	// but that method is only supported starting with Node 21
> +	const uniqueBy = (arr, callback) => {
> +		const map = new Map()
> +		for (const elem of arr) {
> +			map.set(callback(elem), elem)
> +		}
> +		return [...map.values()]
> +	}

Could you please define this function outside the `const prefetchYarnDeps` function - it should improve performance.
