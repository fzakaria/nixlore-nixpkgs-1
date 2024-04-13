From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Sat, 13 Apr 2024 20:56:16 +0000
Message-ID: <297627.rc1564251503@nixpkgs.nixlore.dev>
In-Reply-To: <297627.rc1557547916@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev> <297627.rc1557547916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#discussion_r1564251503
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -252,7 +256,28 @@ buildFHSEnv {
> [...]
> +        latestLinuxVersion="$(jq '[.downloads[] | select(.urls.Linux) | .urls.Linux[] | select(.downloadTitle | test("DaVinci Resolve")) | .downloadTitle]' <(echo "$downloadsJSON") | grep -oP 'DaVinci Resolve \K\d+\.\d+\.\d+' | sort | tail -n 1)"
> +        update-source-version davinci-resolve "$latestLinuxVersion" --source-key=davinci.src
> +
> +        # Since the standard and studio both use the same version we need to reset it before updating studio
> +        sed -i -e "s/""$latestLinuxVersion""/""$currentVersion""/" "$drv"
> +
> +        latestStudioLinuxVersion="$(jq '[.downloads[] | select(.urls.Linux) | .urls.Linux[] | select(.downloadTitle | test("DaVinci Resolve")) | .downloadTitle]' <(echo "$downloadsJSON") | grep -oP 'DaVinci Resolve Studio \K\d+\.\d+\.\d+' | sort | tail -n 1)"
> +        update-source-version davinci-resolve-studio "$latestStudioLinuxVersion" --source-key=davinci.src

@amarshall  This is the only change I'm not sure about.

Since `studio` is so tightly coupled with the standard version I'm hesitant to assume Blackmagic will always release both versions at the same time. If there is a situation where only one of the two packages is bumped a version we might be stuck with the older of the two. I prefer we verify each individually.

But, I'm not entirely sure how the CI would handle one of the two failing.. Might produce an interesting PR we would have to dismiss but figure we can cross that bridge when we get there haha. 

Not set on this though, just my thoughts.
