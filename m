From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: write content hash in fetchNuget
Date: Tue, 16 Jul 2024 07:47:48 +0000
Message-ID: <327475.rc1678920641@nixpkgs.nixlore.dev>
In-Reply-To: <327475.rc1678477346@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev> <327475.rc1678477346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475#discussion_r1678920641
X-GitHub-Login: Smaug123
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

Sigh, I got this right when I described what work I was going to do, just not when I did it :(
