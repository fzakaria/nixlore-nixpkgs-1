From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 15:42:03 +0000
Message-ID: <369421.rc1899630497@nixpkgs.nixlore.dev>
In-Reply-To: <369421.patch.a386f2c84831@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev> <369421.patch.a386f2c84831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#discussion_r1899630497
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -104,7 +104,7 @@ lib.makeOverridable (
>            rhelmot
>            artemist
>          ];
> -        platforms = lib.platforms.unix;
> +        platforms = lib.platforms.freebsd;

Marking these as unix by default was intentional - we automatically add a compat layer to make stuff work on linux when possible. What did you run into?
