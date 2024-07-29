From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 17:16:05 +0000
Message-ID: <330473.rc1695586536@nixpkgs.nixlore.dev>
In-Reply-To: <330473.patch.37014e4ccf57@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.patch.37014e4ccf57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1695586536
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  # Configurable options
> +  configH ?
> +    if conf != null then lib.warn "conf parameter is deprecated; use configH instead" conf else null,
> +  conf ? null,
> +}:
> +
> +# If we set withCustomConfigH, let's not forget configH
> +assert withCustomConfigH -> (configH != null || conf != null);

I am thinking only `configH` should be used, since if someone decided to pass `configH = null; conf = {file}`, there would be `null` used instead of config file, but this check would pass. Maybe even asserting that if `configH` and `conf` are both set, they have to be the same, would make sense here. (or at least a warning) To prevent confusion with preference of those arguments.
