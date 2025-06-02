From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 08:46:01 +0000
Message-ID: <412668.rc2120463518@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2119361794@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2119361794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120463518
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,149 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +        PermissionsStartOnly = "true"; # run mkdir as root
> +        ExecStartPre = [
> +          "${pkgs.coreutils}/bin/mkdir -p ${cfg.path}"
> +          "${pkgs.coreutils}/bin/chown -R ${cfg.user}:${cfg.group} ${cfg.path}"
> +          "${pkgs.coreutils}/bin/chmod 775 ${cfg.path}"
> +        ];

Wasn't aware of this, thanks. I've changed it to use tmpfiles
