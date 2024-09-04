From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 04 Sep 2024 09:27:24 +0000
Message-ID: <332699.rc1743388025@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742722424@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742722424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1743388025
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/libeufin.nix b/nixos/modules/services/taler/libeufin.nix
> @@ -0,0 +1,85 @@
> [...]
> +{
> +  options.services.taler.libeufin.bank = {
> +    enable = lib.mkEnableOption "GNU Taler libeufin bank";
> +    package = lib.mkPackageOption pkgs "libeufin" { };
> +    debug = lib.mkEnableOption "debug logging";
> +  };
> +
> +  config = lib.mkIf (talerEnabled && this.enable) {

We're only using `this.enable` now ([here](https://github.com/NixOS/nixpkgs/pull/332699/files#diff-b0e1f52ea00abac3dcafdec2674afdee490e3e51c1084ee9b2aa5731b88b1690R27)).
