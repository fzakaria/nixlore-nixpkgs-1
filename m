From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Wed, 08 Jan 2025 10:47:41 +0000
Message-ID: <361759.rc1906988106@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1906988106
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.glpiAgent;
> +
> +  format = pkgs.formats.keyValue {
> +    listsAsDuplicateKeys = true;

This doesn't seem correct? According to the documentation, and also your own special casing of the `servers` option, multiple values should be comma separated. Fixing this would also allow removing the explicit `servers` option.
