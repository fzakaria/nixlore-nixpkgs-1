From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:06:55 +0000
Message-ID: <263188.rc1370757267@nixpkgs.nixlore.dev>
In-Reply-To: <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370757267
X-GitHub-Login: h7x4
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

I don't see how this option is useful. If someone wants to generate the service but disable it temporarily for testing purposes, they could set `systemd.user.services.livebook.enable = lib.mkForce false;`. Unless there's a good reason why think lots of people would use it, I think we should drop it.
