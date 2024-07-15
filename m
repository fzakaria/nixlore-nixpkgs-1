From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: write content hash in fetchNuget
Date: Mon, 15 Jul 2024 22:47:06 +0000
Message-ID: <327475.rc1678477346@nixpkgs.nixlore.dev>
In-Reply-To: <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev> <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475#discussion_r1678477346
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -91,10 +92,22 @@ for package in *; do
> [...]
> +        rm "$stripped_file"
> +        (( $? == 12 ))
> +        source_independent_hash=$(nix-hash --type sha256 --sri "$nupkg_file")
> +    fi
> +
>      if [[ "$source" != https://api.nuget.org/v3/index.json ]]; then
> -      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; url = \"$url\"; })"
> +      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; source_independent_hash = \"$source_independent_hash\"; url = \"$url\"; })"

Note: use `lowerCamelCase` for Nix variable names (see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/299c0dad477f0102bcbe20448618a3a65b9b08d1/CONTRIBUTING.md#syntax:~:text=Use%20lowerCamelCase%20for%20variable%20names)).
