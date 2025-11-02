From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 12:12:47 +0000
Message-ID: <401937.rc2484784727@nixpkgs.nixlore.dev>
In-Reply-To: <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484784727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
> @@ -1,500 +1,488 @@
> [...]
> -
> -      environment.systemPackages = [ pkgs.parted ];
> +      vswitch.enable = cfg.network.ovs;
> +    };
>  
> -      networking.hostId = "01234567";
> -      networking.firewall.trustedInterfaces = [ "incusbr0" ];
> +    boot.supportedFilesystems = lib.optionals cfg.storage.zfs [ "zfs" ];

```nix
  boot.supportedFilesystems = { inherit (cfg.storage) zfs; };
```
