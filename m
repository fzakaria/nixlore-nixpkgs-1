From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Sat, 14 Jun 2025 18:42:06 +0000
Message-ID: <416560.rc2147131863@nixpkgs.nixlore.dev>
In-Reply-To: <416560.rc2147027052@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.rc2147027052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2147131863
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +    # tweak the package_config.json to add a languageVersion to the self named entry
> +    # json_serializable breaks if the "interstellar" entry does not have a version key.
> +    # TODO - improve jq to find the entry with a map() or select() rather than specifying 
> +    # the second to last entry with [-2]
> +    preBuild = ''
> +        mkdir -p .dart_tool/flutter_gen
> +        cp pubspec.yaml .dart_tool/flutter_gen/pubspec.yaml

so, turn it off in `postPatch` then its off during the `configurePhase` then turn it back on in `preBuild` so its back on in the `buildPhase`? ok i'll try that.
