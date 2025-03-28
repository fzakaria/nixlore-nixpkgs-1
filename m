From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Fri, 28 Mar 2025 17:46:49 +0000
Message-ID: <383256.rc2019092882@nixpkgs.nixlore.dev>
In-Reply-To: <383256.rc2010906883@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.rc2010906883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2019092882
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -37,15 +54,81 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
> [...]
> +const proxyConnection = async function (proxyUrlParsed, url, fileName, expectedHash, hashType) {
> +	return new Promise((resolve, reject) => {
> +		const urlParsed = new URL(url);
> +		var urlPath = urlParsed.hostname;
> +		if (urlParsed.href.startsWith('https') && urlParsed.port == '') {
> +			urlPath += ":443";
> +		}
> +		http.request({

Most proxies are http not https. Added an if-block to use https if the proxy address is https, http is used otherwise
