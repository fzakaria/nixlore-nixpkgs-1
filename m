From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Mon, 07 Apr 2025 12:48:43 +0000
Message-ID: <346940.rc2031170975@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2031170975
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
> @@ -0,0 +1,121 @@
> [...]
> +          };
> +        };
> +        "10-root" = {
> +          storePaths = [ config.system.build.toplevel ];
> +          contents = {
> +            # This is needed for nixos-enter to work
> +            "/etc/NIXOS".source = pkgs.writeText "NIXOS" "";
> +            "/nix/var/nix/profiles".source = pkgs.runCommand "profiles" { } ''

Not sure if this works. This probably needs to be a proper directory and not a symlink to something in the nix store.
