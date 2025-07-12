From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Updated to accommodate passwordless login for mysql & Module now creates themes directory; nixosTests.bookstack: Updated to also test passwordless login for mysql; bookstack: Changed to allow themes directory to be writable
Date: Sat, 12 Jul 2025 15:58:38 +0000
Message-ID: <422309.rc2202783703@nixpkgs.nixlore.dev>
In-Reply-To: <422309.rc2197460179@nixpkgs.nixlore.dev>
References: <422309@nixpkgs.nixlore.dev> <422309.rc2197460179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422309#discussion_r2202783703
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -132,12 +136,15 @@ in
> [...]
> +    (lib.mkRemovedOptionModule
> +      [
> +        "services"
> +        "bookstack"
> +        "database"
> +        "createLocally"
> +      ]
> +      "This option is deprecated. Please create your database manually or use services.mysql.ensureDatabases and services.mysql.ensureUsers."

Fixed.
