From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 19:12:31 +0000
Message-ID: <400194.rc2129931149@nixpkgs.nixlore.dev>
In-Reply-To: <400194.rc2129210053@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.rc2129210053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129931149
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +        ::: {.warning}
> +        Read upstream's note on Pantalaimon and E2EE support (or lack thereof) in general:
> +        <https://the-draupnir-project.github.io/draupnir-documentation/bot/encryption> and
> +        <https://the-draupnir-project.github.io/draupnir-documentation/shared/dogfood#e2ee-support>.
> +        :::
> +      '';
> +    };

With the addition of third secret for `--http-antispam-authorization-path`/`web.synapseHTTPAntispam.authorization` via https://github.com/NixOS/nixpkgs/pull/400194#issuecomment-2945336107 I decided to move the secrets from top-level to `services.draupnir.secrets`, matching the structure of `services.draupnir.settings`:

- `cfg.secrets.accessToken` for `cfg.settings.accessToken`
- `cfg.secrets.pantalaimon.password` for `cfg.settings.pantalaimon.password`
- `cfg.secrets.web.synapseHTTPAntispam.authorization` for `cfg.settings.web.synapseHTTPAntispam.authorization`
