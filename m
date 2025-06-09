From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: migrate to pkgs/by-name
Date: Mon, 09 Jun 2025 14:51:00 +0000
Message-ID: <415070.rc2135872521@nixpkgs.nixlore.dev>
In-Reply-To: <415070.rc2135413207@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev> <415070.rc2135413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070#discussion_r2135872521
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,25 @@
> +{
> +  replaceVarsWith,
> +  perl,
> +  dbPath ? "/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite",

Add the attr `passthru.dbPath` in `pkgs/by-name/co/command-not-found/package.nix`, then you can use it like this `pkgs.command-not-found.passthru.dbPath` anywhere.
