From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 04 Sep 2024 08:47:04 +0000
Message-ID: <332699.rc1743326224@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742719098@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742719098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1743326224
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +{
> +  options.services.taler.exchange = {
> +    enable = lib.mkEnableOption "the GNU Taler exchange";
> +    package = lib.mkPackageOption pkgs "taler-exchange" { };
> +    denominationConfig = lib.mkOption {
> +      type = lib.types.lines;
> +      default = throw "You must set the denomination config `services.taler.exchange.denominationConfig`.";

Why not? This is an important option which the program does not work correctly without.

The best way to mandate that the user sets it is this way.
