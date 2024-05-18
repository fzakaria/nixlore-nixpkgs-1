From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Sat, 18 May 2024 13:59:03 +0000
Message-ID: <312187.rc1605794349@nixpkgs.nixlore.dev>
In-Reply-To: <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605794349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,101 +150,111 @@ in
> [...]
> +            "login.defs".source = pkgs.writeText "login.defs" (toKeyValue cfg.settings);
> +
> +            # /etc/default/useradd: configuration for useradd.
> +            "default/useradd".source = pkgs.writeText "useradd" ''
>            GROUP=100
>            HOME=/home
>            SHELL=${utils.toShellPath config.users.defaultUserShell}
>          '';

```suggestion
            "default/useradd".source = pkgs.writeText "useradd" ''
              GROUP=100
              HOME=/home
              SHELL=${utils.toShellPath config.users.defaultUserShell}
            '';
```
