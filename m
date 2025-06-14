From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Sat, 14 Jun 2025 18:44:50 +0000
Message-ID: <416560.rc2147137058@nixpkgs.nixlore.dev>
In-Reply-To: <416560.rc2147029972@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.rc2147029972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2147137058
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    # TODO - improve jq to find the entry with a map() or select() rather than specifying 
> +    # the second to last entry with [-2]
> +    preBuild = ''
> +        mkdir -p .dart_tool/flutter_gen
> +        cp pubspec.yaml .dart_tool/flutter_gen/pubspec.yaml
> +        cd .dart_tool/
> +        mv package_config.json orig.package_config.json
> +        jq '.packages[-2] |= {"name": "interstellar", "rootUri": "../", "packageUri": "lib/", "languageVersion": "3.7"}' orig.package_config.json > package_config.json

sorry, I dont know what `Well, buildFlutterApplication should have some flaws.` means in this context?
