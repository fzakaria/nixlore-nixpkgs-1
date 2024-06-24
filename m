From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Mon, 24 Jun 2024 06:53:30 +0000
Message-ID: <307123.rc1650443568@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1650443568
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -31,6 +31,20 @@ in {
> [...]
> +      };
> +
> +      databaseUrl = mkOption {
> +       type = types.str;
> +       default = "";
> +       example = "postgresql:///shiori?host=/run/postgresql";
> +       description = "The connection URL to connect to MySQL or PostgreSQL";
> +      };

Is this a required connection? In that case, I think you should drop the `default`, so that the user will be warned when it is left unset.
