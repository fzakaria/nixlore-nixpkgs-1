From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Fri, 11 Jul 2025 14:26:52 +0000
Message-ID: <416560.rc2200877390@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2200877390
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    substituteInPlace pubspec.yaml --replace-fail "version: 0.0.0" "version: ${version}"
> +
> +    cd .dart_tool/
> +    mv package_config.json orig.package_config.json
> +    jq '.packages[-1] |= {"name": "interstellar", "rootUri": "../", "packageUri": "lib/", "languageVersion": "3.8"}' orig.package_config.json > package_config.json
> +    cd ..
> +

nice, no longer needed. this is updated, the whole thing is re-based. :-)
