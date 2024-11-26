From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.7.5 -> 1.8.3
Date: Tue, 26 Nov 2024 15:21:41 +0000
Message-ID: <354830.rc1858743778@nixpkgs.nixlore.dev>
In-Reply-To: <354830.rc1858484501@nixpkgs.nixlore.dev>
References: <354830@nixpkgs.nixlore.dev> <354830.rc1858484501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354830#discussion_r1858743778
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -4,38 +4,37 @@
> [...]
>      # npm complains of "invalid package". shrug. we can give it a version.
> -    preBuild = ''
> -      jq '.version = "${version}"' package.json | sponge package.json
> +    # esbuild optional dependencies installed explicitly
> +    # as they are missing for non-x86_64-linux in package-lock.json
> +    # nix shell nixpkgs#{nodejs,jd-diff-patch} -c \
> +    #   sh -c "npm add -D esbuild@0.18.20; git difftool -yx jd @ -- package-lock.json > package-lock-esbuild.jd.diff"
> +    prePatch = ''

https://github.com/thomiceli/opengist/pull/393
https://github.com/thomiceli/opengist/pull/392

if these get merged I will either request a 1.8.3 or package the unstable version.

Edit: merged, tagged but I need to push a fix upstream, will do.
