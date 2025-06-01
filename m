From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 01 Jun 2025 17:26:37 +0000
Message-ID: <412668.rc2119361794@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2119361794
X-GitHub-Login: pluiedev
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

Consider using something like `systemd.tmpfiles.settings` to make the system do this declaratively
