From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Nearly unreadable text in some panels
Date: Mon, 01 Jul 2024 10:21:19 +0000
Message-ID: <323296.c2199773573@nixpkgs.nixlore.dev>
In-Reply-To: <323296@nixpkgs.nixlore.dev>
References: <323296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323296#issuecomment-2199773573
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Gnome with this config the text is fine:

```
{
    imports = [
      ./common/user-account.nix
    ];

    services.displayManager.autoLogin = {
      enable = true;
      user = "alice";
    };

    services.xserver.enable = true;
    services.xserver.desktopManager.gnome.enable = true;
    services.xserver.displayManager.gdm.enable = true;
    environment.systemPackages = with pkgs; [
      kdePackages.kdenlive
      kdePackages.breeze
    ];
  }
```
Even when selecting a dark theme. @lelgenio can you tell us more about your config? And can you try `kdePackages.kdenlive`?
