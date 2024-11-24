From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Sun, 24 Nov 2024 01:27:02 +0000
Message-ID: <358586.rc1855324804@nixpkgs.nixlore.dev>
In-Reply-To: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1855324804
X-GitHub-Login: stepbrobd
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

Small nit, imo `pluginsHash` makes the build log a bit too long, maybe `caddy-src-with-plugins` is good enough here?
