From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 05 Feb 2025 03:18:27 +0000
Message-ID: <355025.rc1942191603@nixpkgs.nixlore.dev>
In-Reply-To: <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1942191603
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,467 @@
> [...]
> +              port = mkDefault 29334;
> +              bot = {
> +                username = mkDefault "discordbot";
> +                displayname = mkDefault "Discord bridge bot";
> +                avatar = mkDefault "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
> +              };
> +            };
> +          };

The `default` setting for `services.mautrix-discord.settings` sets some of these fields to `""`. 

~I think it'd be clearer if you just moved these defaults there instead of defining it down here in the config section.~

**EDIT:** See my comment below, `mautrix-discord` will automatically fill in these defaults, so we don't have to explicitly define them in the NixOS module.
