From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 17:12:25 +0000
Message-ID: <365218.rc1901993858@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1901460311@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1901460311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1901993858
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,309 @@
> [...]
> +      type = types.str;
> +      description = "DNS provider for the DNS-01 challenge (required for wildcard domains).";
> +    };
> +
> +    dnsEnvironmentFile = mkOption {
> +      type = types.path;
> +      description = "API secrets for the DNS-01 challenge (required for wildcard domains).";
> +    };

I removed all certificate options, they are now configured individually. See example: https://github.com/archtika/archtika/blob/main/nix/deploy/qs/default.nix).
