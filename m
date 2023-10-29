From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 21:23:18 +0000
Message-ID: <263188.rc1375514761@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370762903@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370762903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375514761
X-GitHub-Login: scvalex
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

That's all the BEAM services.  So, two of them add `bash` to the path, three add `coreutils`, and one adds a bunch of other stuff.

If I had to guess what's going on, different apps in the Erlang distribution need different things (e.g. maybe `mnesia` needs `coreutils` because it does stuff with directories and files).  Or maybe the shell scripts that the Erlang release process generates need different combinations of programs.

I don't know what the general thing to do here is.
