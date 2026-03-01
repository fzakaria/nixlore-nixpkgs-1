From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Sun, 01 Mar 2026 07:37:03 +0000
Message-ID: <411771.rc2868607203@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2868607203
X-GitHub-Login: oddlama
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

Since this service is running as DynamicUser, it might be a good idea to use the new genJqSecretReplacement with loadCredential support (example https://github.com/NixOS/nixpkgs/blob/bdc4065b2b6ef8bb6cba36cadda75a0dd67d2f6a/nixos/modules/services/misc/recyclarr.nix#L14)

Otherwise, it will be hard to give the dynamic user access to secrets in agenix/sops-nix
