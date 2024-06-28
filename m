From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Fri, 28 Jun 2024 08:01:28 +0000
Message-ID: <313671.rc1658317743@nixpkgs.nixlore.dev>
In-Reply-To: <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1658317743
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +        List of sources that should be enabled.
> +        Currently sources which require a secret-code are not supported.
> +      '';
> +    };
> +
> +    disabledRules = mkOption {
> +      type = types.listOf types.str;
> +      # protocol dnp3 seams to be disabled, which causes the signature evaluation to fail, so we disable the

do we need to fix compile options for this to work?
