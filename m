From: "DakshG07" <DakshG07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Sun, 05 May 2024 15:37:36 +0000
Message-ID: <292761.c2094854200@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-2094854200
X-GitHub-Login: DakshG07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I managed to get my theme working with this:
```nix
  services.displayManager.sddm = {
    package = pkgs.lib.mkForce pkgs.libsForQt5.sddm;
    extraPackages = pkgs.lib.mkForce [ pkgs.libsForQt5.qt5.qtgraphicaleffects ];
    enable = true;
    theme = "corners";
  };
```
The `extraPackages` you need may vary with your theme...I started by setting it empty and then just adding the packages it told me were missing.
