From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 14:03:23 +0000
Message-ID: <263188.rc1375443777@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370762903@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370762903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375443777
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +            "--port ${toString cfg.port}"} \
> +          ${optionalString (cfg.cookie != null)
> +            "--cookie ${cfg.cookie}"} \
> +          ${optionalString (cfg.address != null)
> +            "--ip ${cfg.address}"} \
> +        '';
> +      };
> +      path = [ pkgs.bash ];

Does this mean that the erlang package should be amended to always include bash?
