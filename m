From: "kosail" <kosail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Tue, 22 Apr 2025 00:39:50 +0000
Message-ID: <390251.c2819779794@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-2819779794
X-GitHub-Login: kosail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anybody out there trying to install this theme, this can be your solution. It may not be the most accurate way to do the things, but hey, it works at least for me:
```
  services.displayManager.sddm = {
    enable = true;
    extraPackages = with pkgs; [
      sddm-astronaut
     ];

    theme = "sddm-astronaut-theme";
    settings = {
      Theme = {
        Current = "sddm-astronaut-theme";
      };
    };
  };
```
Make sure to have both `sddm-astronaut` and `kdePackages.qtmultimedia`  to your `environment.systemPackages` or users packages.

Note: I use Plasma 6, but still I needed to add `kdePackages.qtmultimedia` to my packages for some reason that I still don't get.  Without this package, the theme did not worked at all, even though I already had `sddm-astronaut` added to my `sddm.extraPackages`) and when I tried  `sddm-greeter-qt6 --test-mode --theme /run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/` it worked seamlessly, but not in the actual login screen.

Anyways, I hope this helps someone in the future. And if someone reads this and found a way to modify the `metadata.desktop` of the theme (to change the theme from `astronaut` to `hyprland_kath` or something else) please let me know. I'm fairly new to NixOS way of doing things.
