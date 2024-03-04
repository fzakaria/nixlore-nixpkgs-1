From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Mon, 04 Mar 2024 09:42:09 +0000
Message-ID: <293034.rc1510877628@nixpkgs.nixlore.dev>
In-Reply-To: <293034.rc1510867310@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev> <293034.rc1510867310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#discussion_r1510877628
X-GitHub-Login: Ma27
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

First of all, we needed a module where we could cheaply test this out without having to rip too much apart (that's why we didn't choose Nextcloud for instance).

Also, I disagree: if a process forks itself, the environment is inherited and the child then has access to the db password even though it doesn't need to (a process can drop privileges after a fork before doing the exec so that the config file can't be read anymore). Second, I still think that having a file that only contains the secret without e.g. being an env, JSON or whatever file is preferable: in case of e.g. nextcloud and notify_push you could give both services access to a `/run/secrets/db-password` which is not possible because the former needs a secretFile in a certain format.
