From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 20:47:30 +0000
Message-ID: <355716.rc2009244103@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009244103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +              db_file = lib.mkOption {
> +                type = lib.types.str;
> +                default = "/var/lib/alist/data.db";
> +                description = "Database location, used by sqlite3.";
> +              };
> +              table_prefix = lib.mkOption {
> +                type = lib.types.str;
> +                default = "alist_";

Is this an upstream default? Otherwise I think we should drop this as nowdays everyone should be using one database per application.
