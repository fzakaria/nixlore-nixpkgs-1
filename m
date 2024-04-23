From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Tue, 23 Apr 2024 05:32:24 +0000
Message-ID: <305286.rc1575662269@nixpkgs.nixlore.dev>
In-Reply-To: <305286.rc1572663079@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.rc1572663079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1575662269
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/devpi-server.nix b/nixos/modules/services/misc/devpi-server.nix
> @@ -0,0 +1,125 @@
> [...]
> +      description = ''
> +        Run node as a replica.
> +        Requires the secretFile option and the primaryUrl to be enabled.
> +      '';
> +    };
> +
> +    secretFile = mkOption {
> +      type = types.str;

I've refactored it to use null or path, but I'm unsure if this might mean that secrets will have to be stored in the nix store, which isn't ideal... 

EDIT: this is actually fine :+1:
