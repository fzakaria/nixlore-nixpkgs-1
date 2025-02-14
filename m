From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:22:40 +0000
Message-ID: <381975.rc1955730129@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1955719666@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1955719666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955730129
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [
> +    pypaInstallHook
> +    setuptoolsBuildHook
> +  ];
> +
> +  buildInputs = [
> +    # zstd from top-level scope, not python-modules scope
> +    pkgs.zstd

This was discussed previously: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885009951

This is to do with how package scopes and `callPackage` works.

TL;DR `callPackage` gets it's auto-args from whatever _scope_ it is part of. In this case, the scope is `python3Packages`.
