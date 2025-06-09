From: "e042" <e042@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 17:44:21 +0000
Message-ID: <415055.rc2136182249@nixpkgs.nixlore.dev>
In-Reply-To: <415055.rc2134768262@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.rc2134768262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136182249
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,203 @@
> [...]
> +        "network.target"
> +        "postgresql.service"
> +      ];
> +      wants = [ "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = "${kutt}/lib/node_modules/kutt/node_modules/.bin/knex migrate:latest";
> +      script = "${cfg.nodePackage}/bin/node server/server.js --production";

I now added wrapper scripts, but I am not entirely shure if it's done in the usual way.
