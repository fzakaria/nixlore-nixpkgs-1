From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.7.5 -> 1.8.3
Date: Tue, 26 Nov 2024 13:05:15 +0000
Message-ID: <354830.rc1858505371@nixpkgs.nixlore.dev>
In-Reply-To: <354830.rc1858484501@nixpkgs.nixlore.dev>
References: <354830@nixpkgs.nixlore.dev> <354830.rc1858484501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354830#discussion_r1858505371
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

I will change this as well as clean up the comments.
Maybe see if the esbuild patch could be upstreamed
