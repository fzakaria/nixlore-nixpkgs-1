From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:45:27 +0000
Message-ID: <362278.rc1872947851@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.172630455962@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.172630455962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872947851
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
> @@ -0,0 +1,119 @@
> [...]
> +            echo '  {'
> +        fi
> +        echo "    \"pname\": \"$id\""
> +        echo "    , \"version\": \"$version\""
> +        echo "    , \"hash\": \"$hash\""
> +        if [[ "$source" != https://api.nuget.org/v3/index.json ]]; then
> +            echo "    , \"url\": \"$url\""
> +        fi

Q: do we want this multi-line or condensed into a single line?

No preference from me, but I know others were concerned about line-count increasing.
