From: "J4MMlE" <J4MMlE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Wed, 14 Jan 2026 16:44:26 +0000
Message-ID: <390251.c3750483271@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3750483271
X-GitHub-Login: J4MMlE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal config that works for me: 
```nix
services.displayManager = {
    sddm = {
      enable = true;
      wayland.enable = true;
      theme = "${pkgs.sddm-astronaut}/share/sddm/themes/sddm-astronaut-theme";
      extraPackages = with pkgs; [
        sddm-astronaut
      ];
    };
  };
```
You just have to use an absolute path for the theme instead of just the name (otherwise its gonna look in `/run/current-system/sw/share/sddm/themes` and not find the theme there)(This way is also suggested in the example of the `sddm.theme` option). In addition to that you need to put it in `extraPackages` as well, so that the `sddm` derivation can consume the `propagatedBuildInputs` from `sddm-astronaut` (which includes `qtmultimedia`).

~It seems, that there is currently no way of putting more themes into  `/run/current-system/sw/share/sddm/themes` (in there are only the default themes from sddm).~ Maybe @ttuegel @K900 have an idea how one could patch `sddm-unwrapped` to maybe include themes specified in `sddm.extraPackages` ~(or any other place for that matter)~.
