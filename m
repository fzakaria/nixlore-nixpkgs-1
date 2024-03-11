From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esdm: update module after 1.0.1 changes
Date: Mon, 11 Mar 2024 12:54:58 +0000
Message-ID: <274307.rc1519669699@nixpkgs.nixlore.dev>
In-Reply-To: <274307.patch.36f1c0c2b3ab@nixpkgs.nixlore.dev>
References: <274307@nixpkgs.nixlore.dev> <274307.patch.36f1c0c2b3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274307#discussion_r1519669699
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -4,49 +4,33 @@ let
> [...]
> -      default = true;
> -      description = lib.mdDoc ''
> -        Enable option for ESDM cuse-urandom service. Determines if the esdm-cuse-urandom.service
> -        is started.
> -      '';
> -    };
> -    procEnable = lib.mkOption {
> +    linuxCompatServices = lib.mkOption {

```suggestion
    enableLinuxCompatServices = lib.mkOption {
```

The option name should probably reflect that this is a simple enable switch.
