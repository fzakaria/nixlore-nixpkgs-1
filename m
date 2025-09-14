From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:00:45 +0000
Message-ID: <398587.rc2347230730@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347230730
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      FIREWALLD_ARGS=${lib.escapeShellArgs cfg.extraArgs}
> +    '';
> +
> +    systemd.packages = [ cfg.package ];
> +    systemd.services.firewalld = {
> +      aliases = [ "dbus-org.fedoraproject.FirewallD1.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

Nit: Can we prefer `getExe` and `getExe' "foo"` to `/bin/foo`?

Also a nit: but all my time running into shellcheck lint errors makes seeing `$foo` usage in shell args very painful; variable usage should almost always be quoted as `"$foo"` 😅 

```suggestion
      serviceConfig.ExecReload = ''
        ${lib.getExe' "kill" pkgs.coreutils} -HUP "$MAINPID"
      '';
```
