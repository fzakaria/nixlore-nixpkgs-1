From: "liamwb" <liamwb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.deluge cannot produce(working) deluged / delugeweb systemd services
Date: Wed, 19 Jun 2024 08:24:31 +0000
Message-ID: <315217.c2178067605@nixpkgs.nixlore.dev>
In-Reply-To: <315217@nixpkgs.nixlore.dev>
References: <315217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315217#issuecomment-2178067605
X-GitHub-Login: liamwb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am having the same or a similar issue. Here is my error:
```
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for liam-server...
restarting sysinit-reactivation.target
warning: the following units failed: deluged.service

× deluged.service - Deluge BitTorrent Daemon
     Loaded: loaded (/etc/systemd/system/deluged.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2024-06-19 18:10:42 AEST; 197ms ago
   Duration: 1.205s
    Process: 122177 ExecStartPre=/nix/store/lbfbbmvndvlsr7ylrpzmycmfvq0icnhi-unit-script-deluged-pre-start/bin/deluged-pre-start (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 4ms

Jun 19 18:10:42 nixos-server systemd[1]: Starting Deluge BitTorrent Daemon...
Jun 19 18:10:42 nixos-server deluged-pre-start[122178]: cp: cannot create regular file '/var/lib/deluge/.config/deluge/core.conf': Permission denied
Jun 19 18:10:42 nixos-server systemd[1]: deluged.service: Control process exited, code=exited, status=1/FAILURE
Jun 19 18:10:42 nixos-server systemd[1]: deluged.service: Failed with result 'exit-code'.
Jun 19 18:10:42 nixos-server systemd[1]: Failed to start Deluge BitTorrent Daemon.
warning: error(s) occurred while switching to the new configuration
```
And here is the relevant snippet of my configuration.nix:
```
  # configure deluge
  services.deluge = {
    enable = true;
    web.enable = true;
    declarative = true;  # applies config, openFirewall, authFile options
    config = {
      max_active_seeding = 100;
      max_active_downloading = 100;
      max_active_limit = 200;
    };
    authFile = "/run/keys/deluge-auth";
    user = "liam-server";
  };
```

It's important to note that I don't know what I'm doing -- I apologise if this is not a helpful contribution.
