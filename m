From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper - ERROR: Request to autoload ... before a user told the service about their session using set_config_dir
Date: Sun, 14 Apr 2024 17:38:02 +0000
Message-ID: <304006.c2054130342@nixpkgs.nixlore.dev>
In-Reply-To: <304006@nixpkgs.nixlore.dev>
References: <304006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304006#issuecomment-2054130342
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The input-remapper remapper service that's part of the system doesn't know which config to use until a user logs in and sets a config folder to use. As far as I can tell this is an intentional design decision for input-remapper, it wants to be multi-user and when you log out and log in as a different user a different config can be loaded.

If you use home-manager something like this works to automate launching the user part of input-remapper on login, assuming your desktop environment supports xdg autostart. An autostart desktop file is the upstream supported way to set it up. 

```
  xdg.configFile."autostart/input-mapper-autoload.desktop" = lib.mkIf nixosConfig.services.input-remapper.enable {
    source = "${nixosConfig.services.input-remapper.package}/share/applications/input-remapper-autoload.desktop";
  };
``` 

Otherwise, launching the input remapper GUI or adding a systemd user service that loads the user config when you log in should also work.
