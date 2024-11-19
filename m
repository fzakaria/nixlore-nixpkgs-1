From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Tue, 19 Nov 2024 06:28:06 +0000
Message-ID: <355785.rc1847711433@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.cc671e2b6baa@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.cc671e2b6baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1847711433
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +            See https://gitlab.com/porn-vault/porn-vault/-/blob/dev/config.example.json
> +          '';
> +          default = defaultConfig;
> +          apply = lib.recursiveUpdate defaultConfig;
> +        };
> +      };
> +    };
> +  };

I get why this would be an option, but it's pretty abnormal in Nixpkgs -- though, I'm not sure how this would usually be handled either. I only know `settings.settings` Isn't Great

Maybe split this into `services.porn-vault.manageSettings` and `services.porn-vault.settings`?

But at the same time, having this kind of setting at all can lead to easy breakage (since as we've already discussed, porn-vault *really* needs it's config file to exist), so maybe this file should always be managed when using the module? Would be best to have some discussion here IMO
