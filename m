From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Mon, 24 Mar 2025 20:50:34 +0000
Message-ID: <383256.rc2010906883@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2010906883
X-GitHub-Login: doronbehar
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

Why not `https.request`?
