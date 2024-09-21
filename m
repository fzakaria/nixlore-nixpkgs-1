From: "tomcharnock-lightcone" <tomcharnock-lightcone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 3.2.14 -> 4.6.2
Date: Sat, 21 Sep 2024 14:02:01 +0000
Message-ID: <337287.c2365198311@nixpkgs.nixlore.dev>
In-Reply-To: <337287@nixpkgs.nixlore.dev>
References: <337287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337287#issuecomment-2365198311
X-GitHub-Login: tomcharnock-lightcone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the raw `default.nix` from this pull request and placed it in my configuration directory i.e. `/etc/nixos/tuxedo-keyboard/default.nix` and in my configuration file (`configuration.nix`) added 
```
boot.kernelModules = [ "tuxedo_keyboard" ];
boot.extraModulePackages = [ ( config.boot.kernelPackages.callPackage ./tuxedo-keyboard/default.nix { } ) ];
```
which mimics `hardware.tuxedo-keyboard.enable = true;` but uses your updated tuxedo-keyboard derivation. Then I do a `nixos-rebuild test` (or `switch` etc.). The module is then available via `modprobe` but won't load because of the `Unknown symbol`.
