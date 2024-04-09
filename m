From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Tue, 09 Apr 2024 12:25:49 +0000
Message-ID: <297627.rc1557547916@nixpkgs.nixlore.dev>
In-Reply-To: <297627.patch.e11b9dd5fda5@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev> <297627.patch.e11b9dd5fda5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#discussion_r1557547916
X-GitHub-Login: amarshall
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

Since drv only supports same version between the two, no need to get the “different” version and can just reuse the one we already got, I think.

```suggestion
        update-source-version davinci-resolve-studio "$latestLinuxVersion" --source-key=davinci.src
```
