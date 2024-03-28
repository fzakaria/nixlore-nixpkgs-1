From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 10:26:45 +0000
Message-ID: <296679.rc1542666399@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542666399
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +      port = lib.mkOption {
> +        type = types.port;
> +        default = 9200;
> +        description = "Web interface port.";
> +      };
> +
> +      domain = lib.mkOption {

We should rename this `url` because 

1. it corresponds to the `OCIS_URL` env var
2. and is not actually just the domain, but the domain with the https prefix.
