From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: write content hash in fetchNuget
Date: Mon, 15 Jul 2024 22:42:50 +0000
Message-ID: <327475.rc1678473106@nixpkgs.nixlore.dev>
In-Reply-To: <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev> <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475#discussion_r1678473106
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -91,10 +92,22 @@ for package in *; do
>        exit 1
>      fi
>  
> +    source_independent_hash=""
> +    nupkg_file=$(echo "$version/$package.$version.nupkg" | tr '[:upper:]' '[:lower:]')
> +    stripped_file=$(mktemp tmp-XXXXXXXX.zip)
> +    if zip --quiet "$nupkg_file" --output-file "$stripped_file" --temp-path "$TMPDIR" --delete .signature.p7s ; then
> +        source_independent_hash=$(nix-hash --type sha256 --sri "$stripped_file")

I really couldn't face trying to find the correct sequence of invocations to make this avoid writing a temporary file now that we've got to pipe the result into `nix-hash`. If people care about that, say so and I'll actually try.
