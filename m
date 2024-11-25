From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Mon, 25 Nov 2024 07:57:29 +0000
Message-ID: <358586.rc1856014790@nixpkgs.nixlore.dev>
In-Reply-To: <358586.rc1855324804@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.rc1855324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1856014790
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

I have added a postInstallCheck as you suggest.

As for the MD5, this is not meant to be secure, just a safety to ensure the user does not forget to update the hash when modifying plugins. A mechanism like this was requested in the original PR.
