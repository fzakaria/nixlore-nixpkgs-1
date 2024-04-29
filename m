From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Mon, 29 Apr 2024 20:43:04 +0000
Message-ID: <297627.rc1583733640@nixpkgs.nixlore.dev>
In-Reply-To: <297627.rc1557547916@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev> <297627.rc1557547916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#discussion_r1583733640
X-GitHub-Login: RossComputerGuy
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

I think we can just roll with it and see what happens heh.
