From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: migrate to pkgs/by-name
Date: Mon, 09 Jun 2025 14:44:03 +0000
Message-ID: <415070.rc2135860123@nixpkgs.nixlore.dev>
In-Reply-To: <415070.rc2135413207@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev> <415070.rc2135413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070#discussion_r2135860123
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,25 @@
> +{
> +  replaceVarsWith,
> +  perl,
> +  dbPath ? "/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite",

Yes, I don't like it either. The current implementation is aimed at maximizing compatibility.

My idea is to remove the `dbPath` option and replace it with `package = pkgs.command-not-found.override { dbPath = ""; };`. I believe this is a more appropriate approach. However, it might make it unclear to users how to configure it properly.

My suggestion is to use `mkRemovedOption` for `dbPath` and include an comment under the `package` option instead. What do you think?
