From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 13 Sep 2024 09:16:01 +0000
Message-ID: <332699.rc1758501788@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742719098@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742719098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1758501788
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

> it is best to use assertions/warnings to get them all at once

Is there an example of how I can do this?
