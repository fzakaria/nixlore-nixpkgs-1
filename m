From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 15:27:51 +0000
Message-ID: <400088.rc2063924911@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2063637735@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2063637735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2063924911
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chasemapper.nix b/nixos/modules/services/web-apps/chasemapper.nix
> @@ -0,0 +1,492 @@
> [...]
> +          };
> +          stadia_api_key = lib.mkOption {
> +            default = "none";
> +            description = ''
> +              Stadia Maps API Key
> +            '';
> +            type = lib.types.str;
> +          };

Isn't this limited by chasemapper itself? It has no way to read in an API key file afaik, and this configuration is just used to generate chasemapper's config file (which ends up in /nix/store). So I would think there's not a ton we can do about this
