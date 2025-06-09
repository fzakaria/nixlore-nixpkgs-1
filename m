From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: migrate to pkgs/by-name
Date: Mon, 09 Jun 2025 13:46:43 +0000
Message-ID: <415070.rc2135757091@nixpkgs.nixlore.dev>
In-Reply-To: <415070.rc2135413207@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev> <415070.rc2135413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070#discussion_r2135757091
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

https://github.com/NixOS/nixpkgs/blob/d92e71021bdf9a81fa91a760890b36f9f84e98d7/nixos/modules/programs/command-not-found/command-not-found.nix#L43-L53

Its originates from the default value of `programs.command-not-found.dbPath`.

I tried to point it to the path of the package build output so it could be used within a flake. However, after attempting to search with `nix-locate`, it seems that `programs.sqlite` is specific to the Nix channel and is not built as part of any individual package.
