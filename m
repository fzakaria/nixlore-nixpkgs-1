From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Sun, 24 Nov 2024 07:19:53 +0000
Message-ID: <358586.rc1855382737@nixpkgs.nixlore.dev>
In-Reply-To: <358586.rc1855324804@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.rc1855324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1855382737
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +65,53 @@ buildGoModule {
> [...]
> +        vendorHash = null;
> +        subPackages = [ "." ];
> +        src = let
> +          pluginsSorted = builtins.sort builtins.lessThan plugins;
> +          pluginsList = lib.concatMapStrings (plugin: "${plugin}-") pluginsSorted;
> +          pluginsHash = builtins.hashString "sha1" pluginsList;
> +        in stdenv.mkDerivation {
> +          pname = "caddy-src-with-plugins-${pluginsHash}";

It's there to ensure a cached build is not used when adding/removing a plugin. This was one of the request in https://github.com/NixOS/nixpkgs/pull/317881#issuecomment-2258807399.
