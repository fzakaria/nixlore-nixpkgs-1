From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Wed, 15 Oct 2025 15:56:35 +0000
Message-ID: <411771.rc2433140010@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2433140010
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,128 @@
> [...]
> +      preStart = ''
> +        # Generate config including secret values.
> +        ${utils.genJqSecretsReplacementSnippet cfg.settings "/run/perses/config.yaml"}
> +      '';
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/perses ${
> +          lib.escapeShellArgs (

Nit: this could be `utils.escapeSystemdExecArgs` to also escape systemd specifiers (things like `%i`)
