From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 19:28:18 +0000
Message-ID: <410912.rc2107788274@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107420905@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107420905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107788274
X-GitHub-Login: Jappie3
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

yo I love that custom merge function approach - thanks!
