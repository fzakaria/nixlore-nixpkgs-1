From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Mon, 28 Oct 2024 20:33:22 +0000
Message-ID: <335846.rc1819713364@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1819713364
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/autotierfs.nix b/nixos/modules/services/autotierfs.nix
> @@ -0,0 +1,87 @@
> [...]
> +    system.fsPackages = [ cfg.package ];
> +
> +    # Not necessary for module to work but makes it easier to pass config into cli
> +    environment.etc = builtins.mapAttrs (n: v: { source = v; }) (
> +      lib.attrsets.mapAttrs' (
> +        name: value: lib.attrsets.nameValuePair "${(configName name)}.conf" (value)
> +      ) configFiles
> +    );

```suggestion
    environment.etc = lib.mapAttrs' (
      name: value: lib.nameValuePair "${(configName name)}.conf" { source = value; }
    ) configFiles;
```
