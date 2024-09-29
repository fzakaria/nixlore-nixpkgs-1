From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: handle packages that are locally linked
Date: Sun, 29 Sep 2024 07:37:15 +0000
Message-ID: <342186.rc1779971289@nixpkgs.nixlore.dev>
In-Reply-To: <342186.patch.2462edca106c@nixpkgs.nixlore.dev>
References: <342186@nixpkgs.nixlore.dev> <342186.patch.2462edca106c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342186#discussion_r1779971289
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -88,14 +88,15 @@ const isGitUrl = pattern => {
> [...]
> +    const split = pkg.key.split(marker)
> +    if (split.length == 2) {
> +      console.info(`ignoring lockfile entry "${split[0]}" which points at path "${split[1]}"`)
> +      return
> +    } else if (split.length > 2) {
> +      throw new Error(`The lockfile entry key "${pkg.key}" contains "${marker}" more than once. Processing is not implemented.`)
> +    }
> +  }

Could you please keep the tab indentation?
