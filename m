From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Thu, 17 Apr 2025 01:08:08 +0000
Message-ID: <395624.rc2048027596@nixpkgs.nixlore.dev>
In-Reply-To: <395624.rc2045841997@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev> <395624.rc2045841997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#discussion_r2048027596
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

Updated - let me know what you think. I will create and link the appimageTools PR here.
