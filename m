From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 05 Feb 2025 18:15:26 +0000
Message-ID: <355025.rc1943445207@nixpkgs.nixlore.dev>
In-Reply-To: <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1943445207
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,467 @@
> [...]
> +        default = true;
> +        description = ''
> +          Whether to add registration file to `services.matrix-synapse.settings.app_service_config_files` and
> +          make Synapse wait for registration service.
> +        '';
> +      };
> +
> +      settings = lib.mkOption rec {

Testing out this module more today, I noticed that the `settings` default can be simplified by removing everything except for the `bridge.encryption` & `logging` settings. `mautrix-discord` will automatically fill in these defaults if they're not specified.

`defaultText` could also be removed because the `default` would no longer be computed from other options.

Then also, the assertions for `cfg.settings.appservice.id` & `cfg.settings.appservice.bot.username` could be removed, because `mautrix-discord` will automatically define defaults for these, so an assertion would be redundant.
