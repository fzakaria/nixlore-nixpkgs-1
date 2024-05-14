From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Tue, 14 May 2024 07:10:46 +0000
Message-ID: <292761.c2109444936@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-2109444936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm experiencing this issue with the `catppuccin-sddm` package in nixpkgs on Hyprland, however, using [this](https://github.com/NixOS/nixpkgs/blob/6518ca2f6e57ee27876fef6f1e72b40cad0fbd04/pkgs/data/themes/catppuccin-sddm/default.nix) `catppuccin-sddm` package from an old PR works fine for me.
> 
> ```
> May 13 22:50:27 will-desktop sddm[1770]: The theme at "/run/current-system/sw/share/sddm/themes/catppuccin-mocha" requires missing "/nix/store/3a8ilym4yp223ppv4pijmnmi2paxr5hq-sddm-wrapped/bin/sddm-greeter-qt6" . Using fallback theme.
> ```

By default, SDDM falls back to Qt5. You have to override the package version with this:

```nix
displayManager.sddm.package = pkgs.kdePackages.sddm;
```
