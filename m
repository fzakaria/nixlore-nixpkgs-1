From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 13:28:52 +0000
Message-ID: <398587.rc2347332586@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347229480@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347229480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347332586
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    services.logrotate.settings."/var/log/firewalld" = {
> +      copytruncate = true;
> +      minsize = "1M";
> +    };
> +
> +    environment.etc."sysconfig/firewalld".text = ''
> +      FIREWALLD_ARGS=${lib.escapeShellArgs cfg.extraArgs}
> +    '';

It seems that the file is always installed with content as in https://github.com/firewalld/firewalld/blob/v2.3.1/config/firewalld.sysconfig.

If users want to remove the file they can just set `enable = false;`.
