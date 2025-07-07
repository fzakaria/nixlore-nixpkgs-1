From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Mon, 07 Jul 2025 18:26:56 +0000
Message-ID: <416560.rc2190781131@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2190781131
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  #     the last entry with [-1]
> +  # 3 - run build_runner to make model .part files and language locale gen
> +  preBuild = ''
> +    substituteInPlace pubspec.yaml --replace-fail "generate: false" "generate: true"
> +
> +    cd .dart_tool/
> +    mv package_config.json orig.package_config.json
> +    jq '.packages[-1] |= {"name": "interstellar", "rootUri": "../", "packageUri": "lib/", "languageVersion": "3.7"}' orig.package_config.json > package_config.json

updated.
