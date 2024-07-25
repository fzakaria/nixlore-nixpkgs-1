From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Thu, 25 Jul 2024 00:44:31 +0000
Message-ID: <329591.rc1690627240@nixpkgs.nixlore.dev>
In-Reply-To: <329591.r2198029655@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev> <329591.r2198029655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#discussion_r1690627240
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -53,7 +55,24 @@ in
> [...]
> +          pkgs.fishWrapper.override {
> +            pluginPkgs = with pkgs.fishPlugins; [
> +              autopair
> +              fifc
> +              done
> +            ];
> +          }
> +        '';

How would users be suggested to use fish, `programs.fish.plugins` or `programs.fish.package = pkgs.fishWrapper.override` ?

Do not include both implementations of the same feature in user documentation, especially if one of them is a legacy implementation.
