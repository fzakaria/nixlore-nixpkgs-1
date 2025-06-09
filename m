From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: migrate to pkgs/by-name
Date: Mon, 09 Jun 2025 14:39:31 +0000
Message-ID: <415070.rc2135851433@nixpkgs.nixlore.dev>
In-Reply-To: <415070.rc2135413207@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev> <415070.rc2135413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070#discussion_r2135851433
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

The only thing I don't like here is that we are duplicating the location of `dbPath`. I would prefer to avoid that, do you have an idea?
