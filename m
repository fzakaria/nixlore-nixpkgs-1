From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Tue, 23 Sep 2025 11:55:53 +0000
Message-ID: <383256.rc2372061596@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2372061596
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -43,12 +95,86 @@ const downloadFileHttps = (fileName, url, expectedHash, verbose, hashType = 'sha
> [...]
> +          redirectUrl = await connectionSelector(url, fileName, expectedHash, verbose, hashType);
> +        } catch (err) {
> +          reject(err);
> +          break;
> +        }
> +        redirects += 1;
> +        if (redirectUrl == "") {
> +          resolve()

missing semicolon
