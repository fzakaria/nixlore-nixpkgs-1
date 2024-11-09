From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 03:04:53 +0000
Message-ID: <349149.rc1835232532@nixpkgs.nixlore.dev>
In-Reply-To: <349149.rc1835202316@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.rc1835202316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835232532
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # - Despite JSON being valid YAML (and the JSON passing the config validator),
> +  # there seem to be some issues with JSON in the final build - potentially due to
> +  # the way the client parses things
> +  # - Instead, we use `yq-go` to convert it to yaml
> +  # Config validation needs to happen after yarnConfigHook, since it's what sets the yarn offline cache
> +  postYarnConfigHook = lib.optional (settings != { }) ''
> +    echo "Writing settings override..."
> +    yq --output-format yml '${builtins.toFile "conf.json" ''${builtins.toJSON settings}''}' > user-data/conf.yml

Its built as a astatic webapp, so it needs the configuration as part of building the pavkage. If it were running as a full node server (like it does in docker), then it rebuilds automatically as you change a config file.
The static part is based on one of the methods in the dashy docs, so it's supported by upstream as an option.
