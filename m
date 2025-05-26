From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 14:02:09 +0000
Message-ID: <410912.rc2107420905@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107420905
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -401,18 +283,104 @@ in
> [...]
> +            ;
> +          inherit (lib) elemAt;
> +          section = submodule (
> +            { name, ... }:
> +            let
> +              # splits name on the first space
> +              # and return null when name is a list - e.g. [definition 1-entry 1]
> +              splits = if builtins.isList name then null else builtins.match "([^ ]+) (.+)" name;

1. builtins.isList checks whether the argument is an object of type list, this will never be true because "name" is always a string
2. with a slightly modified submodule type, you can extract the intended name even when the container of this is a list, so this handles all cases and you can remove the parsing in formatKeyValue. See https://github.com/2xsaiko/nixpkgs/commit/push-nplnzxkytsqp
