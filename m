From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sat, 04 Jan 2025 00:15:48 +0000
Message-ID: <335846.rc1902247304@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.eb4087160241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1902247304
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/autotierfs.nix b/nixos/modules/services/autotierfs.nix
> @@ -0,0 +1,96 @@
> [...]
> +  generateConfigName =
> +    name: builtins.replaceStrings [ "/" ] [ "-" ] (lib.strings.removePrefix "/" name);
> +  configFiles = builtins.mapAttrs (
> +    name: val: ini.generate "${generateConfigName name}.conf" val
> +  ) cfg.settings;
> +
> +  getMountDeps =
> +    settings: builtins.concatStringsSep " " (builtins.catAttrs "Path" (builtins.attrValues settings));

```suggestion
  getMountDeps = toString (lib.mapAttrsToList (lib.const (lib.getAttr "Path")) testObject);
```
