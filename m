From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: drop ensurePermissions option
Date: Tue, 13 Feb 2024 10:04:37 +0000
Message-ID: <287602.rc1487527742@nixpkgs.nixlore.dev>
In-Reply-To: <287602.rc1485665738@nixpkgs.nixlore.dev>
References: <287602@nixpkgs.nixlore.dev> <287602.rc1485665738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287602#discussion_r1487527742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -161,33 +161,6 @@ in
>                '';
>              };
>  
> -            ensurePermissions = mkOption {

It generates a `config.assertions` block next to the `options.option_that_is_removed` and this won't work in a submodule.
