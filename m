From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Tue, 23 Sep 2025 11:56:53 +0000
Message-ID: <383256.rc2372064132@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2372064132
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -43,12 +95,86 @@ const downloadFileHttps = (fileName, url, expectedHash, verbose, hashType = 'sha
> [...]
> +      res.on('error', e => {
> +        return reject(e)
> +      })
> +    }).end()
> +  })
> +};
> +
> +const proxyConnection = async function (proxyUrlParsed, url, fileName, expectedHash, verbose, hashType) {

There is no point in this function being async when it also returns a Promise. Please _either_ use async/await _or_ return a promise.
