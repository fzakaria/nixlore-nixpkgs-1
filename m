From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Tue, 03 Mar 2026 09:49:26 +0000
Message-ID: <411771.rc2877243795@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2868607203@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2868607203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2877243795
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,126 @@
> [...]
> +    systemd.services.perses = {
> +      description = "Perses Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +
> +      preStart = ''
> +        # Generate config including secret values.
> +        ${utils.genJqSecretsReplacementSnippet cfg.settings "/run/perses/config.yaml"}

That's neat. Didn't know that. Thanks for the pointer.
Done.
