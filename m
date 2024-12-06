From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Fri, 06 Dec 2024 18:44:28 +0000
Message-ID: <362525.c2523939298@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2523939298
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using Hyprland from the Hyprland flake?

No. The relevant part of my config looks roughly like this:

```nix
let
  package = pkgs.hyprland;
in {
  programs.hyprland = {
    enable = true;
    inherit package;
  };

  home-manager.users.josh.wayland.windowManager.hyprland = {
    enable = true;
    inherit package;
  };
};
```

... with `pkgs` being the stable nixos revision I am on (b681065).
