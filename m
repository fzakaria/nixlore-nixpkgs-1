From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Sat, 29 Mar 2025 17:24:53 +0000
Message-ID: <383256.rc2019875467@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2019875467
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -40,12 +92,86 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
> [...]
> +				return resolve("");
>  			})
> -			res.on('error', e => reject(e))
> -		})
> -		get(url)
> +			res.on('error', e => {
> +				return reject(e)
> +			})

Same here.
