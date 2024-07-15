From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: write content hash in fetchNuget
Date: Mon, 15 Jul 2024 22:40:21 +0000
Message-ID: <327475.rc1678470553@nixpkgs.nixlore.dev>
In-Reply-To: <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev> <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475#discussion_r1678470553
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -91,10 +92,21 @@ for package in *; do
> [...]
>  
> +    source_independent_hash=""
> +    nupkg_file=$(echo "$version/$package.$version.nupkg" | tr '[:upper:]' '[:lower:]')
> +    stripped_file=$(mktemp tmp-XXXXXXXX.zip)
> +    if zip --quiet "$nupkg_file" --output-file "$stripped_file" --temp-path "$TMPDIR" --delete .signature.p7s ; then
> +        source_independent_hash=$(nix-hash --type sha256 --sri "$stripped_file")
> +        rm "$stripped_file"
> +    else

It's a bit sad that we've duplicated the logic from make-nuget-deps's definition of `fetchNuget`.
