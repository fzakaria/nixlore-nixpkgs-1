From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Mon, 24 Mar 2025 20:57:05 +0000
Message-ID: <383256.rc2010915479@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2010915479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -37,15 +54,81 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
> [...]
> -				} else if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h} for ${url}`))
> -				resolve()
> +				} else if (h != expectedHash) {
> +					reject(`hash mismatch, expected ${expectedHash}, got ${h} for ${url}`);
> +					return;
> +				}
> +				resolve("");
> +				return;

Another change not related to the main purpose of the PR? TBH I don't understand the functional difference, but the minimum I'd like to request is to decouple this change to a separate commit.
