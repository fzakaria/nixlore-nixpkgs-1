From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Mon, 07 Jul 2025 07:11:32 +0000
Message-ID: <422093.rc2189163300@nixpkgs.nixlore.dev>
In-Reply-To: <422093.rc2183178482@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.rc2183178482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2189163300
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

Hi,

Ok I think I know what you mean. However, I'm not sure how to add the `patchShebangs` into the module code, would you mind giving me an example ? From what I understood, this is meant to be used inside a package derivation, not a NixOS module but I'm surely wrong.

I also added an option to add binaries to the services' PATH to avoid putting bash in direct dependency of the service.
