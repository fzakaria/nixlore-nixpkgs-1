From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 10 Jul 2024 06:48:36 +0000
Message-ID: <318015.rc1671709121@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1671702225@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1671702225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1671709121
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
> @@ -12,6 +12,15 @@ const fixupYarnLock = async (lockContents, verbose) => {
> [...]
> +				console.warn(`no resolved URL for package ${dep}`)
> +				var maybeFile = dep.split("@", 2)[1]
> +				if (maybeFile.startsWith("file:")) {
> +					console.log(`Rewriting URL for local file dependency ${dep}`)
> +					pkg.resolved = maybeFile
> +				}
> +				return [dep, pkg]
> +			}

> I can only confirm that, when building my `ente-web` package (see above) which has local file dependencies, this worked correctly. The relevant part of the output:
> 
> ```
> no resolved URL for package ffmpeg-wasm@file:./apps/photos/thirdparty/ffmpeg-wasm
> Rewriting URL for local file dependency ffmpeg-wasm@file:./apps/photos/thirdparty/ffmpeg-wasm
> no resolved URL for package photoswipe@file:./apps/photos/thirdparty/photoswipe
> Rewriting URL for local file dependency photoswipe@file:./apps/photos/thirdparty/photoswipe
> ```
> 
> Cannot comment on the implementation itself, just that it worked for me as expected.

Oh excellent, thanks!
