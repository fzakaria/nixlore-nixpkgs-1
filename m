From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Sun, 22 Feb 2026 07:12:56 +0000
Message-ID: <353890.rc2837271643@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r2837271643
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,772 @@
> [...]
> +              "${baseDir}/.seaweedfs/filer.toml" = {
> +                mode = "0644";
> +                user = "seaweedfs";
> +                group = "seaweedfs";
> +                content = cfg.filer.tomlConfig;
> +              };
> +            };
> +          };

These need to be added to the attribute set via an `optionalAttrs` merge as currently if both are unset you will receive an error.

```
error: dynamic attribute '""' already defined at /nix/store/m198lj7rbz2ksg3l833jrxxh58y6hs6f-source:522:11
        at /nix/store/m198lj7rbz2ksg3l833jrxxh58y6hs6f-source:532:11:
           531|
           532|           ${lib.optionalString (cfg.filer.tomlConfig != null) "seaweedfs-config"} = {
              |           ^
           533|             d = {
```
