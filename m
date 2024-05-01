From: "EndlessPeak" <EndlessPeak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Wed, 01 May 2024 05:05:53 +0000
Message-ID: <292761.c2087983683@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-2087983683
X-GitHub-Login: EndlessPeak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are experiencing this issue likely because Plasma 6 sets `services.displayManager.sddm.extraPackages` and includes Qt6 packages. If you set that option to `mkForce []`, the error would likely disappear. Of course other issues might crop up if you were implicitly relying on those packages existing.

I have apply `lib.mkForce` in my code like this:

```nix
services = {
    xserver.enable = true;

    desktopManager.plasma6= {
        enable = true;
        enableQt5Integration = true;
    };

    # Enable Sddm
    displayManager.sddm = {
       enable = true;
       package = lib.mkForce pkgs.libsForQt5.sddm;
       theme = "${import ./sddm-theme.nix { inherit pkgs;}}";
    };
};
```

but nix still complain 
```
error: builder for '/nix/store/gmcpabrr9aa24gsh5c6iw3266psxmirg-sddm-wrapped.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/r8a6ss3xnc9j4yrgajbvy8wnn359cpkq-qtbase-6.7.0
       >     /nix/store/pblcbcbida7wmpyb6brhcasrj8rg5jpk-qtbase-5.15.12-dev
       For full logs, run 'nix log /nix/store/gmcpabrr9aa24gsh5c6iw3266psxmirg-sddm-wrapped.drv'.
```

did I miss something?
