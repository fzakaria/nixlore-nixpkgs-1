From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Thu, 19 Dec 2024 23:58:04 +0000
Message-ID: <358586.rc1893275916@nixpkgs.nixlore.dev>
In-Reply-To: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1893275916
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +66,83 @@ buildGoModule {
> [...]
> +      }: caddy.overrideAttrs (finalAttrs: prevAttrs:
> +      let
> +        pluginsSorted = builtins.sort builtins.lessThan plugins;
> +        pluginsList = lib.concatMapStrings (plugin: "${plugin}-") pluginsSorted;
> +        pluginsHash = builtins.hashString "md5" pluginsList;
> +        pluginsWithoutVersion = builtins.filter (p: !lib.hasInfix "@" p) pluginsSorted;
> +      in
> +      assert lib.assertMsg (builtins.length pluginsWithoutVersion == 0)

Another non-blocking nit, but in general `builtins` should be avoided because sometimes we have polyfills for older versions of Nix inside `lib`, so in general we should always prefer using `lib`.
