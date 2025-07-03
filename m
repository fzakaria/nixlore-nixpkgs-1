From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 16:17:15 +0000
Message-ID: <422093.rc2183189767@nixpkgs.nixlore.dev>
In-Reply-To: <422093.rc2183178482@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.rc2183178482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2183189767
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
> @@ -0,0 +1,178 @@
> [...]
> +    };
> +
> +    systemd.services.backrest = {
> +      description = "Web-accessible backup solution built on top of restic.";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      path = [ pkgs.bash ]; # Needed for the hooks to work

The "command" hooks, unfortunately... : https://garethgeorge.github.io/backrest/cookbooks/command-hook-examples

I would have preferred not to put bash in the env, but otherwise, this wont work. Do you have a better idea by any chance ?
