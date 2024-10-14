From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Mon, 14 Oct 2024 19:55:11 +0000
Message-ID: <348402.rc1800003863@nixpkgs.nixlore.dev>
In-Reply-To: <348402.rc1798936698@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev> <348402.rc1798936698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1800003863
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dotultimate/default.nix b/pkgs/development/tools/misc/dotultimate/default.nix
> @@ -0,0 +1,241 @@
> [...]
> +          local jetbrains_platform="$2"
> +
> +          local download=$(jq -r ".downloads[\"$jetbrains_platform\"]" <<< "$latest_release")
> +          local download_url=$(jq -r '.link' <<< "$download")
> +          local download_sha256=$(curl -s "$(jq -r ".checksumLink" <<< "$download")" | cut -d ' ' -f1)
> +
> +          update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" "$download_sha256" "$download_url" \
> +            --system="$system" --ignore-same-version

> `--system="$system"` does not really work

It's [used quite a lot in nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22--system%3D%22&type=code), are all of those wrong? 

> it is not generally possible to use it to update Darwin source on Linux. 

It's working for me, so I'm curious when would it not work? (except IFD I guess)
 

I'm getting both the url and hash from the updater api anyway so the way to go might be just generating a json file? Or is there a way to modify values in a nix file more semantically without relying on eval+sed?
