From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 11:56:13 +0000
Message-ID: <267640.c1817488547@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817488547
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also just not worry about the ``/dev/sdXx:/dev/sdZz`` issue, and get rid of the ``IFS`` here. (And in bcachefs.nix)
https://github.com/NixOS/nixpkgs/blob/b3e8dae766a3db1f0845a598f71e1267292a470a/nixos/modules/system/boot/stage-1-init.sh#L89-L91
``nixos-generate-config`` DOES give the correct config using ``UUID=`` syntax now.

```nix
{
 ...
  boot.extraModulePackages = [ ];

  fileSystems."/" =
    { device = "UUID=7b12f60f-5a7d-4e06-a915-60ff5e794ef2";
      fsType = "bcachefs";
    };

  fileSystems."/boot" =
 ...
}
```
