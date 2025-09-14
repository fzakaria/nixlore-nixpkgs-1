From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 09:57:14 +0000
Message-ID: <398587.rc2347229480@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347229480
X-GitHub-Login: MattSturgeon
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

Just as a tip, if you wanted, you could use [`toShellVars`](https://noogle.dev/f/lib/toShellVars) here:

```suggestion
    environment.etc."sysconfig/firewalld".text = lib.toShellVars {
      FIREWALLD_ARGS = cfg.extraArgs;
    };
```

Also: should this file only exist when `cfg.extraArgs != []`? If so, that can be achieved using `environment.etc."sysconfig/firewalld" = mkIf` (note the mkIf needs to wrap the file-submodule), or you could also set `environment.etc."sysconfig/firewalld".enable`.
