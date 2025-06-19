From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: set services.postgresql.package in remote-databases test
Date: Thu, 19 Jun 2025 07:49:49 +0000
Message-ID: <417821.rc2156373978@nixpkgs.nixlore.dev>
In-Reply-To: <417821.patch.76116b8b31db@nixpkgs.nixlore.dev>
References: <417821@nixpkgs.nixlore.dev> <417821.patch.76116b8b31db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417821#discussion_r2156373978
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -973,7 +973,7 @@ in
>              '';
>            path = [
>              cfg.package
> -            config.services.postgresql.package
> +            (if config.services.postgresql.enable then config.services.postgresql.package else pkgs.postgresql)

I think this should be conditioned on `databaseActuallyCreateLocally` like the others around here, e.g. `++ lib.optional databaseActuallyCreateLocally "postgresql.service";`.

Hypothetical case: I enabled a very old postgresql on this machine for another service, but don't use it for mastodon. Mastodon uses a remote postgresql instance. In this case I want to use the latest `psql` available, because those are always backwards-compatible - and I don't know which version is running on the remote host.
