From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Mon, 03 Jun 2024 19:09:47 +0000
Message-ID: <316918.rc1624925109@nixpkgs.nixlore.dev>
In-Reply-To: <316918.patch.db10d610ddb2@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev> <316918.patch.db10d610ddb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#discussion_r1624925109
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -55,7 +56,17 @@ let
> [...]
> +  pluginOverrides' = lib.mapAttrs
> +    (plugName: plugVal: lib.throwIf
> +      (isInList plugName deprecatedPlugins)
> +      "beets evaluation error: Plugin ${plugName} was enabled in pluginOverrides, but it was deprecated. Remove it to fix evaluation."
> +      plugVal
> +    )
> +    pluginOverrides
> +  ;

I find `isInList` a bit confusing. What's the reason you're not using `lib.elem` (which is an alias to `builtins.elem`)? Also, you should be able omit the `plugVal` and just curry the inner function.

```suggestion
  pluginOverrides' = lib.mapAttrs
    (plugName: lib.throwIf
      (lib.elem plugName deprecatedPlugins)
      "beets evaluation error: Plugin ${plugName} was enabled in pluginOverrides, but it was deprecated. Remove it to fix evaluation."
    )
    pluginOverrides
  ;
```
