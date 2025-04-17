From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Thu, 17 Apr 2025 01:05:48 +0000
Message-ID: <395624.rc2048026089@nixpkgs.nixlore.dev>
In-Reply-To: <395624.rc2045841997@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev> <395624.rc2045841997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#discussion_r2048026089
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -1,69 +1,57 @@
> [...]
>        text = ''
>          set -o errexit
> -        latestLinux="$(curl -s https://download.todesktop.com/2003241lzgn20jd/latest-linux.yml)"
> -        version="$(echo "$latestLinux" | yq -r .version)"
> -        update-source-version beeper "$version" "" "https://download.beeper.com/versions/$version/linux/appImage/x64" --source-key=src.src
> +        latestLinux="$(curl --silent --output /dev/null --write-out "%{redirect_url}\n" https://api.beeper.com/desktop/download/linux/x64/stable/com.automattic.beeper.desktop)"
> +        version="$(echo "$latestLinux" |  grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
> +        update-source-version beeper "$version" "" "https://beeper-desktop.download.beeper.com/builds/Beeper-$version.AppImage"

After digging into the code, I have a clean solution that might require some documentation. 

Rather than hacking in / duplicating the `wrapType2` code (in particular the `src` passthru) to use with `wrapAppImage`, it makes more sense to update `wrapType2` to pass through the `postExtract` feature created in #261190.
I noticed other PRs that ran into the same issue, such as #295447, and it seems like the intended use of `wrapType2` is to run `wrapAppImage` on the `src` of `extract`, which `postExtract` should apply.

I'll update this PR accordingly and create a new one for `postExtract`. I did also review other uses of `postExtract` and confirmed this PR would be the first one to use it in `wrapType2`, so there should be no behavior change to other packages. However, I do think it makes sense to document this change; furthermore, in instances where you don't need to reference `appimageContents` (for example, if only a `substituteInPlace` is needed), you could just use `wrapType2` with `postExtract` and greatly simplify.
