From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Thu, 17 Apr 2025 00:05:30 +0000
Message-ID: <395624.rc2047961047@nixpkgs.nixlore.dev>
In-Reply-To: <395624.rc2045841997@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev> <395624.rc2045841997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#discussion_r2047961047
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

Sorry, still figuring out how to make this `updateScript` work with the rest of the build. The issue is we either need to use `wrapAppImage` in order to bring over the modified `registerLinuxConfig()` function from `linux-*.mjs` file, or we need another way to modify that file in the final output such that `registerLinuxConfig()` is a no-op without having to use `wrapAppImage`. 

As an aside, I logged a bug with Beeper, hoping they will either wipe out this function or at least move it into a button or cmd-line option. Per [this comment here](https://github.com/NixOS/nixpkgs/issues/389967#issuecomment-2774596232), that js script is not doing anything correct/useful. I confirmed after inspecting the code that it was inconsistent with the provided desktop file and contained hardcoded paths.

Are you familiar with `wrapAppImage` and how it behaves differently from `wrapType2`? If we can fix the `update-source-version` to adjust accordingly, this will solve our problem until the `postExtract` is no longer needed - we can easily move the `substituteInPlace` call under `wrap*`.`extraInstallCommands`

In case you want to give it a try as well, I tried basing off of the original structure from `master` where we have `extract`, `wrap`, and `mkDerivation`, but it seemed like coping the `resources` folder had no effect on the offending `linux-*.mjs` script, which is probably being referenced elsewhere.
