From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:43:15 +0000
Message-ID: <362278.rc1872944100@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.172630455962@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.172630455962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872944100
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
> @@ -0,0 +1,119 @@
> [...]
> +        id=$(xmlstarlet sel -t -v /_:package/_:metadata/_:id "$version"/*.nuspec)
> +
> +        if grep -qxF "$id.$version.nupkg" "$excluded_list"; then
> +            continue
> +        fi
> +
> +        # packages in the nix store should have an empty metadata file
> +        used_source="$(jq -r 'if has("source") then .source else "" end' "$version"/.nupkg.metadata)"

I think we can use jq's [alternation operator](https://jqlang.github.io/jq/manual/#alternative-operator) here? Similar to nix's `or`, python's `or`, JS's `||`, etc; it uses the alternate value if the lhs is missing, null, or false.

`jq -r '.source // ""'`
