From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Wed, 25 Oct 2023 00:04:05 +0000
Message-ID: <262915.rc1370959134@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1370954755@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1370954755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1370959134
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,149 @@
> [...]
> +          if [[ ! -d logs ]]; then
> +            # Don't download certificates issued before the first launch
> +            exec ${cfg.package}/bin/certspotter -start_at_end ${lib.escapeShellArgs cfg.extraFlags}
> +          fi
> +        ''}
> +        exec ${cfg.package}/bin/certspotter ${lib.escapeShellArgs cfg.extraFlags}
> +      '';
> +      serviceConfig = {

But how can we tell what a hook might want to do? It's totally up the a user to provide one and they might wish to do ~anything with one.

Also note that this is running as a non-root user, so has no capabilities.
