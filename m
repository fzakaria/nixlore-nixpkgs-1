From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Tue, 25 Nov 2025 22:08:55 +0000
Message-ID: <385497.c3577784565@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-3577784565
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further to what hustlerone mentioned, it might be worth trying to bisect recent nixpkgs commits?
@LovesTha did it start happening after a rebuild when inputs/channels have been updated/refreshed?
If so, it might be worth noting down what nixpkgs/build times they happened at.

Looking at my very terrible and poorly maintained repo, here's some workaround specialisations worth trying. I remember I ended up just disabling kmscon from my config and keeping a specialisation around with it enabled just in case lol

initially:

```nix
{pkgs,lib,...}:{
  specialisation = {
    mainkern.configuration = {boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;};
    nokmscon.configuration = {services.kmscon.enable = lib.mkForce false;};
    gdm.configuration = {
      services.displayManager.sddm.enable = lib.mkForce false;
      services.xserver.displayManager.gdm.enable = true;
    };
  };
}
```

ended up removing all kmscon enabling and did as below:

```nix
{pkgs,lib,...}: {
  specialisation = {
    kmscon.configuration = {
      services.kmscon = {
        enable = true;
        hwRender = true;
        fonts = [
          {
            name = "MesloLGS NF";
            package = pkgs.meslo-lgs-nf;
          }
        ];
        useXkbConfig = true;
        extraConfig = "font-size=14";
        extraOptions = "--term xterm-256color";
      };
    };
    norm.configuration = {
      boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
      services.scx = {
        enable = lib.mkForce false; # by default uses scx_rustland scheduler
      };
    };
  };
}
```

just set my previously impacted machine to update inputs and rebuild so will try to test tomorrow.
