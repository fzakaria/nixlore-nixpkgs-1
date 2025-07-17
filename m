From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Thu, 17 Jul 2025 10:50:14 +0000
Message-ID: <414337.rc2213012475@nixpkgs.nixlore.dev>
In-Reply-To: <414337.rc2194144045@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.rc2194144045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2213012475
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,161 @@
> [...]
> +      };
> +      # the flag values will all be overwritten if also defined in the env file
> +      script = ''
> +        exec ${lib.getExe pkgs.newt-go} \
> +        ${lib.optionalString (!isNull cfg.id) "--id ${cfg.id} \\"}
> +        ${lib.optionalString (!isNull cfg.endpoint) "--endpoint ${cfg.endpoint} \\"}
> +        --log-level ${cfg.logLevel}
> +      '';

good one, fixed.
