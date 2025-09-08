From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 18:24:58 +0000
Message-ID: <406847.rc2331032425@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330861830@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330861830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2331032425
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +                type = types.str;
> +                description = "The database name";
> +              };
> +
> +              user = mkOption {
> +                type = types.str;
> +                description = "The database user";
> +              };

I guess using `"ente"` as a default here would not hurt, although I am not sure whether it would have much utility. When someone does not use a local db, I would presume they want to specify these explicitly to match their database name and user. And when they use the local db the default will not matter, right?
