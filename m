From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Sat, 18 May 2024 13:58:31 +0000
Message-ID: <312187.rc1605794313@nixpkgs.nixlore.dev>
In-Reply-To: <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605794313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,101 +150,111 @@ in
> [...]
> +      ];
> +
> +      security.loginDefs.settings.CHFN_RESTRICT =
> +        lib.mkIf (cfg.chfnRestrict != null) cfg.chfnRestrict;
> +
> +      environment.systemPackages = lib.optional config.users.mutableUsers cfg.package
> +                                   ++ lib.optional (lib.types.shellPackage.check config.users.defaultUserShell) config.users.defaultUserShell
> +                                   ++ lib.optional (cfg.chfnRestrict != null) pkgs.util-linux;

```suggestion
      security.loginDefs.settings.CHFN_RESTRICT = lib.mkIf (cfg.chfnRestrict != null) cfg.chfnRestrict;

      environment.systemPackages = lib.optional config.users.mutableUsers cfg.package
        ++ lib.optional (lib.types.shellPackage.check config.users.defaultUserShell) config.users.defaultUserShell
        ++ lib.optional (cfg.chfnRestrict != null) pkgs.util-linux;
```
