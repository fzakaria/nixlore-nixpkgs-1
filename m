From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 19:36:49 +0000
Message-ID: <422093.rc2183625604@nixpkgs.nixlore.dev>
In-Reply-To: <422093.rc2183178482@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.rc2183178482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2183625604
X-GitHub-Login: acid-bong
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

Nope, that's NixOS-specific, and it's not the only distro Nix can be used with (also, if such a script were used in building, it'd error out, since the sandbox wouldn't have access to those paths). `patchShebangs` just hardcodes the current Nixpkgs' Bash path (or any other executable, look it up at the manual and in its source code), so that the resulting script is only using stuff from Nix store and nothing else
