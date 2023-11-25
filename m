From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:16:13 +0000
Message-ID: <269551.rc1404814697@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404813209@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404813209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404814697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,76 @@
> [...]
> +    inherit (pkgs.stdenv.hostPlatform) libDir;
> +    ldsoBasename = last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker);
> +  in
> +    "L+ /${libDir}/${ldsoBasename} - - - - ${stub-ld}";
> +in {
> +  options.environment.stub-ld = mkOption {
> +    type = types.bool;
> +    default = true;

I can see where you're coming from but I think the only good way to actually test this is to unleash it onto users' systems.

This is also a module that is mostly useful to those with little NixOS experience, so it should absolutely be enabled by default at some point.
