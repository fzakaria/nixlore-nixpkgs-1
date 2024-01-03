From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Wed, 03 Jan 2024 11:55:50 +0000
Message-ID: <276547.rc1440370340@nixpkgs.nixlore.dev>
In-Reply-To: <276547.rc1435881859@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.rc1435881859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1440370340
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.downloadDirectory}"
> +    ];

Suggestion: use `tmpfiles.settings` instead of stringly-typed option.
