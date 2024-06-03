From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Mon, 03 Jun 2024 19:36:57 +0000
Message-ID: <316918.rc1624952401@nixpkgs.nixlore.dev>
In-Reply-To: <316918.rc1624925109@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev> <316918.rc1624925109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#discussion_r1624952401
X-GitHub-Login: doronbehar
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

Thanks for the code suggestion! [I didn't find `lib.elem` from some reason in noogle.dev](https://github.com/nix-community/noogle/issues/227) so I invented it myself. I'm a bit confused how does your code works, but in anycase it is better.
