From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 20:39:53 +0000
Message-ID: <349149.rc1835520625@nixpkgs.nixlore.dev>
In-Reply-To: <349149.rc1803844938@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.rc1803844938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835520625
X-GitHub-Login: khaneliman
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

I think this is up to your discretion, since running the config check regardless would basically be like implementing a checkPhase test. It could be nice to spot broken releases/commits.
