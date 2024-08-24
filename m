From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.17.2 -> 0.24.18
Date: Sat, 24 Aug 2024 13:58:52 +0000
Message-ID: <336887.rc1729995703@nixpkgs.nixlore.dev>
In-Reply-To: <336887.patch.3dbf96ec913f@nixpkgs.nixlore.dev>
References: <336887@nixpkgs.nixlore.dev> <336887.patch.3dbf96ec913f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336887#discussion_r1729995703
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/sqld/default.nix b/pkgs/servers/sql/sqld/default.nix
> @@ -1,35 +1,45 @@
> [...]
> +  cargoBuildFlags = [
> +    "--bin"
> +    "sqld"
> +  ];
> +
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = "${src}/Cargo.lock";

This is import-from-derivation, which is not allowed in Nixpkgs.
