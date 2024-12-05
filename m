From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: assign an optional priority variable to externalPlugins
Date: Thu, 05 Dec 2024 12:42:58 +0000
Message-ID: <361821.rc1871315624@nixpkgs.nixlore.dev>
In-Reply-To: <361821.patch.260a5f177a7a@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev> <361821.patch.260a5f177a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821#discussion_r1871315624
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -32,7 +32,7 @@ in buildGoModule rec {
>  
>    # Override the go-modules fetcher derivation to fetch plugins
>    modBuildPhase = ''
> -    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
> +    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do sed -i "$plugin" plugin.cfg; done

When adding multiple plugins, the plugin placed at the back may not get the expected absolute position. How to solve this?
