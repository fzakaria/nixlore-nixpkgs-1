From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 16:00:44 +0000
Message-ID: <380731.rc2424451111@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2424220951@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2424220951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424451111
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.beszel-agent = {

I think even having `TOKEN` and `KEY` options is a anti-pattern. We shouldn't encourage users to store secrets using plaintext in nix-store. If they do want, the can do that (via environment option).
We could add separate `KEY_FILE` and `TOKEN_FILE` options. wdyt?
