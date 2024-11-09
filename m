From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `services.displayManager.sddm.themePackages`
Date: Sat, 09 Nov 2024 19:54:59 +0000
Message-ID: <354834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354834
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same way it used in plymouth 
https://github.com/NixOS/nixpkgs/blob/50cff47c417ca9530671786e14038d39a9e08762/nixos/modules/system/boot/plymouth.nix#L75

Before:

 ```nix
{
  services = {
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      theme = "sugar-dark";
    };
  };

  environment.systemPackages = with pkgs; [
    sddm-sugar-dark
  ];
}
```


After:
 ```nix
{
  services = {
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      theme = "sugar-dark";
      themePackages = [ pkgs.sddm-sugar-dark ];
    };
  };
}
```

PS: probably worth changing it in many more places. How to add enhancement label?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354834
