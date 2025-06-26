From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcr-ssh-agent: SSH_AUTH_SOCK not set and service not started automatically
Date: Thu, 26 Jun 2025 12:45:33 +0000
Message-ID: <420193.c3008368452@nixpkgs.nixlore.dev>
In-Reply-To: <420193@nixpkgs.nixlore.dev>
References: <420193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420193#issuecomment-3008368452
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: When Hyprland is started with uwsm $SSH_AUTH_SOCK is set correctly.

I encountered another issue (unrelated to this one or this package) as starting with uwsm seems to start the "system" Hyprland, which was not the same version as my "home" Hyprland.
I have to use the approach mentioned [here](https://github.com/Duckonaut/split-monitor-workspaces/issues/30) to get a Hyprland plugin that I use working. 

Because I am now starting Hyprland through uwsm I also have to override the "system" version of Hyprland like so
```
    programs.hyprland = {
      enable = true;
      withUWSM = true; # recommended for most users
      ....

      package = inputs.hyprland.packages.${pkgs.system}.hyprland;
      portalPackage = inputs.hyprland.packages.${pkgs.system}.xdg-desktop-portal-hyprland;
    };
```

But as mentioned above this is a separate issue unrelated to this one.
