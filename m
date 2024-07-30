From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Tue, 30 Jul 2024 01:41:04 +0000
Message-ID: <330473.rc1696159934@nixpkgs.nixlore.dev>
In-Reply-To: <330473.rc1695586536@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.rc1695586536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1696159934
X-GitHub-Login: AndersonTorres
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

Done.
