From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Sat, 08 Mar 2025 12:48:14 +0000
Message-ID: <387511.r2669131420@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#pullrequestreview-2669131420
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution!

Tested the basics of the module on X11: enabled the module, declared a setting, rebooted, and I can see the notification window with the applied setting.

However when I'm logged into a desktop with this module enabled and I change some settings (eg. `services.dunst.settings.urgency_normal.foreground = "#ff0000";`), I won't see the new settings applied until I restart the system. IIRC the easiest way to fix this is make a dunst systemd service with a restart trigger that has the generated dunstrc file.

FYI theres a [dunst home-manager module](https://home-manager-options.extranix.com/?query=dunst&release=master), here's a brief comparison to this PR:
- this PR allows easily disabling X11 or Wayland, while in hm you set and overriden dunst package
- this PR uses dunst as dbus package, while [hm creates a systemd service](https://github.com/nix-community/home-manager/blob/12e26a74e5eb1a31e13daaa08858689e25ebd449/modules/services/dunst.nix#L180-L196) and live config reloading works there
- the hm module has some extra icon and wayland config options, and allows using a user provided dunstrc for quick reloading (no need to rebuild)

I understand if you'd like to use dunst more easily without home-manager, I'm not against this idea. I'd say making the config reload work (without having to reboot) would be sufficient to get this merged, if you'd like to proceed :)

Also an example for `settings` would be nice.
