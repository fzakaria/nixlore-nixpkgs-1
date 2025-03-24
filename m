From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Mon, 24 Mar 2025 20:55:50 +0000
Message-ID: <383256.rc2010913658@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2010913658
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -20,15 +21,31 @@ const exec = async (...args) => {
> [...]
> -				return;
> -			}
> -			if(res.statusCode === 301 || res.statusCode === 302) {
> -				return get(res.headers.location, redirects + 1)
> +		const options = {
> +			agent: agent,
> +		};
> +		https.get(url, options, (res) => {

I'm not sure it'll work because I'm not fluent in JS, but perhaps:

```suggestion
		https.get(url, {
			agent: agent,
		}, (res) => {
```
