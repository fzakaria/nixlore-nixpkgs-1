From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:06:25 +0000
Message-ID: <353651.rc1871658651@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871617820@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871617820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871658651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +            type = lib.types.nullOr lib.types.path;
> +            default = null;
> +            description = ''
> +              Listen on a UNIX socket at the specified path. If listening on a UNIX socket,
> +              listening on an address will be disabled. The `address` option must be set to
> +              `null` (the default value). You must add your reverse proxy to the `conduwuit`
> +              group or set {option}`services.conduwuit.group` to a group your reverse proxy
> +              is part of.

We should not suggest people to use the group name explicitly if we already have an option for that.
