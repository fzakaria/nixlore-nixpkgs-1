From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 17:05:55 +0000
Message-ID: <296134.rc1554013097@nixpkgs.nixlore.dev>
In-Reply-To: <296134.rc1553960885@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev> <296134.rc1553960885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#discussion_r1554013097
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -62,28 +107,26 @@ for package in *; do
>          continue
>      fi
>  
> -    for source in "${remote_sources[@]}"; do
> -      url="${base_addresses[$source]}$package/$version/$package.$version.nupkg"
> -      if [[ "$source" == "$used_source" ]]; then
> +    source=$(get_source_by_key "$package")

I think I know how to address this and hard-coded path
