From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:48:05 +0000
Message-ID: <263188.rc1370794246@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370757267@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370757267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370794246
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to install a user service for Livebook.  Unless
> +        `enableUserService` is also set, users will have to manually activate
> +        the service with `systemctl --user enable livebook`.
> +      '';
> +    };

To be honest, I don't see why it's useful either, but a bunch of the other user services have it, so I added it too.  For example `services.emacs.install`.  I'm happy to remove it.  Should I?
