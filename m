From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Tue, 04 Jun 2024 09:54:21 +0000
Message-ID: <316918.rc1625712820@nixpkgs.nixlore.dev>
In-Reply-To: <316918.patch.db10d610ddb2@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev> <316918.patch.db10d610ddb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#discussion_r1625712820
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -55,7 +55,15 @@ let
>    };
>  
>    basePlugins = lib.mapAttrs (_: a: { builtin = true; } // a) (import ./builtin-plugins.nix inputs);
> -  allPlugins = lib.mapAttrs (n: a: mkPlugin { name = n; } // a) (lib.recursiveUpdate basePlugins pluginOverrides);
> +  pluginOverrides' = lib.mapAttrs
> +    (plugName: lib.throwIf
> +      (basePlugins.${plugName}.deprecated or false)
> +      "beets evaluation error: Plugin ${plugName} was enabled in pluginOverrides, but it is deprecated. Remove it to fix evaluation."

Hm, maybe also:

```suggestion
      "beets evaluation error: Plugin ${plugName} was enabled in pluginOverrides, but it has been removed. Remove the override to fix evaluation."
```
