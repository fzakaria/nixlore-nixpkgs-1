From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 17:28:05 +0000
Message-ID: <327966.rc1681431923@nixpkgs.nixlore.dev>
In-Reply-To: <327966.rc1681387300@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.rc1681387300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681431923
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -451,7 +486,47 @@ in
> [...]
> +      };
> +
> +      upgrade = mkOption {
> +        type = types.submodule {
> +          options = {
> +            enable = mkEnableOption "Major version automatic upgrades";
> +
> +            enablePreviousInstallationAutodetection = lib.mkOption {

I wanted to avoid accidental "upgrades", which would start new fresh DB instead of actually upgrading. 
I found it quite difficult to distinguish clean install from upgrade and missing 'current' symlink in databaseDir.

This tries to avoid the situation, where someone upgrades the major version, but haven't run the DB at least once with this feature merged and thus not having the symlink. I expect in most cases the activation script would exit early, because the symlink exists, this just handles the one edge-case

I think the assertion is too strict and can be simplified, but I wanted to have more opinions on this before doing so

naming is pain 😅
