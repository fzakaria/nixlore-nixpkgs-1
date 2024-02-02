From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 10:16:26 +0000
Message-ID: <278454.rc1475849591@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475849591
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,89 @@
> [...]
> +      } // (builtins.mapAttrs (_: val: toString val) cfg.settings);
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        User = "mealie";
> +        ExecStartPre = "${pkg.python.interpreter} ${pkg}/bin/init_db.py";
> +        ExecStart = "${pkg}/bin/start-mealie -b ${cfg.listenAddress}:${builtins.toString cfg.port}";
> +        EnvironmentFile = lib.optional (cfg.credentialsFile != null) cfg.credentialsFile;

It's probably better to not set the option at all than to an empty list.

```suggestion
        EnvironmentFile = lib.mkIf (cfg.credentialsFile != null) cfg.credentialsFile;
```
