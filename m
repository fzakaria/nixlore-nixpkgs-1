From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.17.2 -> 0.24.18
Date: Sat, 24 Aug 2024 15:01:39 +0000
Message-ID: <336887.rc1730014630@nixpkgs.nixlore.dev>
In-Reply-To: <336887.rc1729995703@nixpkgs.nixlore.dev>
References: <336887@nixpkgs.nixlore.dev> <336887.rc1729995703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336887#discussion_r1730014630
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

Which other package?  I don't see any other occurrence of `lockFile = "${src}` in Nixpkgs, and it shouldn't get past CI.

The right way to do it is the way it was done before, by including Cargo.lock in Nixpkgs.
