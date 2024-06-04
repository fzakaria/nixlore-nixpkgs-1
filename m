From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acousticbrainz-client: remove
Date: Tue, 04 Jun 2024 04:19:55 +0000
Message-ID: <316918.rc1625320027@nixpkgs.nixlore.dev>
In-Reply-To: <316918.rc1625172779@nixpkgs.nixlore.dev>
References: <316918@nixpkgs.nixlore.dev> <316918.rc1625172779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316918#discussion_r1625320027
X-GitHub-Login: doronbehar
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
> +      (builtins.hasAttr "deprecated" basePlugins.${plugName})

> ... otherwise it will throw if `deprecated` is explicitly set to `false`.

Good idea! Thanks again.
