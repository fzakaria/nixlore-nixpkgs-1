From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Sun, 20 Jul 2025 00:29:50 +0000
Message-ID: <390251.c3092654549@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3092654549
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dreamail:
> I found the solution. You should add the pkg `sddm-astronaut` to `sddm.extraPackages` Otherwise sddm will not found the deps

This did not work for me. I just get the default SDDM theme. So far, only adding  `sddm-astronaut` and `kdePackages.qtmultimedia` to `environment.systemPackages` has worked for me.

@lolwhat-codesucc:
> You need to explicitly use the qt6 sddm version by adding services.displayManager.sddm.package = pkgs.kdePackages.sddm; to your config. And make sure to do all the previous steps described in the thread as well.

At least on the current NixOS unstable, this does *not* work, and instead, I get these error messages:
```
error: The option `services.displayManager.sddm.package' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/a1g3vsq1bmx6c0fngq2aylirbacwqy36-source/configuration.nix': <derivation sddm-wrapped>
       - In `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source/nixos/modules/services/desktop-managers/plasma6.nix': <derivation sddm-wrapped>
```
Looks like I already default to the Qt6 SDDM.
