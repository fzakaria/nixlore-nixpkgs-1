From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: fix programs not found error in scripts
Date: Sun, 27 Oct 2024 19:06:41 +0000
Message-ID: <345841.c2440139671@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841#issuecomment-2440139671
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As someone who added the uwsm module, how would I configure this without HM? Genuinely want to know.

The only part of my configuration that *requires* HM is declaratively setting the default session.

The following snippet should work if you are using Sway/Hyprland's NixOS modules:

```nix
{
  services.displayManager.enable = true;
  programs.uwsm = {
    enable = true;
    waylandCompositors = {
      sway = {
        prettyName = "Sway";
        comment = "Sway with systemd";
        binPath = lib.getExe config.programs.sway.package;
      };
      hyprland = {
        prettyName = "Hyprland";
        comment = "Hyprland with systemd";
        binPath = lib.getExe config.programs.hyprland.package;
      };
    };
  };
}
```

Though you would need to make sure to run `uwsm finalize` after Sway/Hyprland have started (i.e. add `exec uwsm finalize` to the config for Sway)
