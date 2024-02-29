From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 18:38:28 +0000
Message-ID: <286522.c1971729754@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1971729754
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I right click the application menu and "Edit Applications" Kmail shows up and the old programs do not, that is good.

I can probably save the config and have the menu show the proper applications. But I want to figure out why it isnt working automatically.

I have also installed kmail-account-wizard: Is that supposed to show up in system settings, or is that within kmail only?

Here is the output of kded6:
```console
$ systemctl --user status plasma-kded6.service
● plasma-kded6.service - KDE Daemon 6
     Loaded: loaded (/run/current-system/sw/share/systemd/user/plasma-kded6.service; linked-runtime; preset: enabled)
     Active: active (running) since Thu 2024-02-29 11:27:15 MST; 10min ago
   Main PID: 2494 (.kded6-wrapped)
      Tasks: 12 (limit: 76930)
     Memory: 49.4M (peak: 49.8M)
        CPU: 911ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/session.slice/plasma-kded6.service
             └─2494 /nix/store/3v2fzd42c0y53bq2b4kzin21nd7nif1w-kded-6.0.0/bin/kded6

Feb 29 11:27:15 neo systemd[2320]: Started KDE Daemon 6.
Feb 29 11:27:15 neo kded6[2494]: QDBusObjectPath: invalid path "/modules/plasma-session-shortcuts"
Feb 29 11:27:15 neo kded6[2494]: kf.dbusaddons: The kded module name "plasma-session-shortcuts" is invalid!
Feb 29 11:27:15 neo kconf_update[2591]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/ark.upd defined Version=5 but Version=6 was expected
Feb 29 11:27:15 neo kconf_update[2591]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/dolphin_detailsmodesettings.upd defined Version=5 but Version=6 was expected
Feb 29 11:27:15 neo kconf_update[2591]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/gtkconfig.upd defined Version=5 but Version=6 was expected
Feb 29 11:27:15 neo kconf_update[2591]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/konsole.upd defined Version=5 but Version=6 was expected
Feb 29 11:27:15 neo kconf_update[2591]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/okular.upd defined Version=5 but Version=6 was expected
Feb 29 11:27:15 neo kded6[2494]: org.kde.plasma.dataengine.geolocation: gpsd not found
Feb 29 11:27:15 neo kded6[2494]: "location"
```
