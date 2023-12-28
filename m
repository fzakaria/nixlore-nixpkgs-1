From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Thu, 28 Dec 2023 17:19:16 +0000
Message-ID: <277368.rc1437793789@nixpkgs.nixlore.dev>
In-Reply-To: <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1437793789
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
> @@ -0,0 +1,208 @@
> [...]
> +    serviceDependencies = lib.mkOption {
> +      type = with lib.types; listOf str;
> +      default = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
> +      defaultText = lib.literalExpression ''
> +        optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnits
> +      '';
> +      description = lib.mdDoc ''
> +        List of Systemd services to require and wait for when starting the application service.

`systemd units` is the right term here I believe
