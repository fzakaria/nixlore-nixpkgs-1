From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Sun, 23 Jun 2024 18:49:21 +0000
Message-ID: <322000.c2185268203@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2185268203
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I tried testing with this, it does not work. Are the values even being applied in a Wayland session?

```nix
  programs.hyprland.systemd.setPath = lib.mkForce false;
  services.xserver.updateDbusEnvironment = true;
  services.xserver.displayManager.importedVariables = [
    "PATH"
    "XDG_DATA_DIRS"
  ];
```

Tried on the Hyprland version on nixos-unstable.
