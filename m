From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 05 Feb 2025 18:26:05 +0000
Message-ID: <355025.rc1943461383@nixpkgs.nixlore.dev>
In-Reply-To: <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1943461383
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,467 @@
> [...]
> +          message = ''
> +            The options with information about the homeserver:
> +            `services.mautrix-discord.settings.homeserver.domain` and
> +            `services.mautrix-discord.settings.homeserver.address` have to be set.
> +          '';
> +        }
> +        {
> +          assertion = cfg.settings.bridge.permissions != { };

To also handle when `cfg.settings.bridge.permissions` is not defined (rather than just empty):

```suggestion
          assertion = cfg.settings.bridge.permissions or { } != { };
```
