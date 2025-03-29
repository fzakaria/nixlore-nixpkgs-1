From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Sat, 29 Mar 2025 17:24:04 +0000
Message-ID: <383256.rc2019874839@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2019874839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -20,15 +21,66 @@ const exec = async (...args) => {
> [...]
> -				reject('Too many redirects!');
> -				return;
> -			}
> +		https.get(url, {
> +			agent: agent,
> +		}, (res) => {
>  			if(res.statusCode === 301 || res.statusCode === 302) {
> -				return get(res.headers.location, redirects + 1)

Could it be that this change can be decoupled from the main functionality addition this PR suggests?
