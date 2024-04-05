From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 16:16:24 +0000
Message-ID: <296134.rc1553960885@nixpkgs.nixlore.dev>
In-Reply-To: <296134.patch.14b4be739b61@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev> <296134.patch.14b4be739b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#discussion_r1553960885
X-GitHub-Login: corngood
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

This will no longer loop over sources.  I believe that would still be needed.
