From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 18:58:12 +0000
Message-ID: <263375.rc1372198663@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.c250e8ee9496@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.c250e8ee9496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372198663
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cpu-energy-meter.nix b/nixos/modules/programs/cpu-energy-meter.nix
> @@ -0,0 +1,29 @@
> [...]
> +    package = mkPackageOption pkgs "cpu-energy-meter" { };
> +  };
> +
> +  config =
> +    let
> +      cfg = config.programs.cpu-energy-meter;
> +    in
> +    lib.mkIf cfg.enable {

`lib.mkIf` directly on `config` can be a bit scary sometimes due to nixos' internal workings. Just a heads up in case you start getting infinite recursion while working on this.
