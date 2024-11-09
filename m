From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 03:09:07 +0000
Message-ID: <349149.rc1835233060@nixpkgs.nixlore.dev>
In-Reply-To: <349149.rc1803844938@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.rc1803844938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835233060
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +  # - If no settings are passed, use the default config provided by upstream
> +  # - Despite JSON being valid YAML (and the JSON passing the config validator),
> +  # there seem to be some issues with JSON in the final build - potentially due to
> +  # the way the client parses things
> +  # - Instead, we use `yq-go` to convert it to yaml
> +  # Config validation needs to happen after yarnConfigHook, since it's what sets the yarn offline cache
> +  postYarnConfigHook = lib.optional (settings != { }) ''

One benefit of doing the config check regardless is that when updating to a new package version it should fail to build before doing a full compile, which can take a bit even on powerful/recent hardware
