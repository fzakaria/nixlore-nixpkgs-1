From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: auto update cargo.lock
Date: Mon, 05 Aug 2024 07:21:01 +0000
Message-ID: <332269.rc1703654189@nixpkgs.nixlore.dev>
In-Reply-To: <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
References: <332269@nixpkgs.nixlore.dev> <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332269#discussion_r1703654189
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
> @@ -14,10 +14,10 @@ YAZI_RELEASE=$(
> [...]
>  # Get release information
>  latestBuildDate=$(echo "$YAZI_RELEASE" | jq -r ".published_at")
> -latestVersion=$(echo "$YAZI_RELEASE" | jq -r ".tag_name")
> +tagName=$(echo "$YAZI_RELEASE" | jq -r ".tag_name")
>  
>  latestBuildDate="${latestBuildDate%T*}" # remove the timestamp and get the date
> -latestVersion="${latestVersion:1}"      # remove first char 'v'
> +latestVersion="${tagName:1}"      # remove first char 'v'

it's more readable if the comments are aligned, in my opinion

```suggestion
latestVersion="${tagName:1}"            # remove first char 'v'
```
