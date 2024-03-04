From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Mon, 04 Mar 2024 09:36:04 +0000
Message-ID: <293034.rc1510867310@nixpkgs.nixlore.dev>
In-Reply-To: <293034.patch.6ebacf82d254@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.patch.6ebacf82d254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1510867310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
> @@ -45,20 +38,21 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
>        services = {
>          hedgedoc = {
>            enable = true;
>            settings.db = {
>              dialect = "postgres";
>              user = "hedgedoc";
> -            password = "$DB_PASSWORD";
> +            password = lib.stringFromRuntimeFile "/run/secrets/hedgedoc-db-password";

This is not a great example as we can just set the CMD_DB_PASSWORD env and avoid this all together.
