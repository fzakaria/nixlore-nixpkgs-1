From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 18:58:38 +0000
Message-ID: <356468.rc1850834153@nixpkgs.nixlore.dev>
In-Reply-To: <356468.rc1850826523@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.rc1850826523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850834153
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -3,10 +3,12 @@
> [...]
>    python3,
> +  runCommand,
>    withNgSuffix ? true,
>  }:
> -python3.pkgs.buildPythonApplication {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "nixos-rebuild-ng";
>    version = "0.0.0";

Until we get to an actual first release I am not sure how much sense it would make to arbitrary set versions here.

Even if we do set a version in future right now the code has no way to show those versions (e.g.: we don't have a `--version` flag) unless the user inspect the package, so trying to track a version here is useless for now.
