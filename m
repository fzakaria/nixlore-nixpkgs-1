From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: change the variable from FLAKE to NH_FLAKE
Date: Sat, 26 Apr 2025 23:28:35 +0000
Message-ID: <402161.rc2061820375@nixpkgs.nixlore.dev>
In-Reply-To: <402161.patch.860541165fdb@nixpkgs.nixlore.dev>
References: <402161@nixpkgs.nixlore.dev> <402161.patch.860541165fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402161#discussion_r2061820375
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -77,7 +77,7 @@ in
>      environment = lib.mkIf cfg.enable {
>        systemPackages = [ cfg.package ];
>        variables = lib.mkIf (cfg.flake != null) {
> -        FLAKE = cfg.flake;
> +        NH_FLAKE = cfg.flake;

would be better to use something similar to what home-manager does in case someone wants to use an old nh version
```suggestion
        let
          packageVersion = lib.getVersion cfg.package;
        in
        if lib.versionAtLeast packageVersion "4.0.0" then { NH_FLAKE = cfg.flake; } else { FLAKE = cfg.flake; }
```
