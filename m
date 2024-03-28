From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 10:28:03 +0000
Message-ID: <296679.rc1542668401@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542668401
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,154 @@
> [...]
> +        type = types.port;
> +        default = 9200;
> +        description = "Web interface port.";
> +      };
> +
> +      domain = lib.mkOption {
> +        type = types.str;
> +        default = "http://localhost:9200";

The default should be with `https` because with the default config we have here it will generate is own self signed certs.
