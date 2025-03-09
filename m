From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 12:45:41 +0000
Message-ID: <386878.rc1986314011@nixpkgs.nixlore.dev>
In-Reply-To: <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.patch.e803cf377ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986314011
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,261 @@
> [...]
> +      name = "openbao";
> +      group = "openbao";
> +      uid = config.ids.uids.openbao;
> +      description = "OpenBao daemon user";
> +    };
> +    users.groups.openbao.gid = config.ids.gids.openbao;
> +
> +    systemd.tmpfiles.rules = lib.optional (

Let's use `systemd.tmpfiles.settings` instead.
