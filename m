From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Wed, 08 Nov 2023 12:58:44 +0000
Message-ID: <261993.c1801845171@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1801845171
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi !
Since this update, the `fwupd-refresh.service` systemd service is often failing:
```
× fwupd-refresh.service - Refresh fwupd metadata and update motd
     Loaded: loaded (/etc/systemd/system/fwupd-refresh.service; linked; preset: enabled)
    Drop-In: /nix/store/yajqps1gpd29kjd82vhahm7dvd23nnm6-system-units/fwupd-refresh.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Wed 2023-11-08 13:44:51 CET; 12min ago
TriggeredBy: ● fwupd-refresh.timer
       Docs: man:fwupdmgr(1)
    Process: 438948 ExecStart=/nix/store/i5zibv8lxbb2br78kd3dphdmnlp84a9b-fwupd-1.9.6/bin/fwupdmgr refresh (code=exited, status=1/FAILURE)
   Main PID: 438948 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 22ms

Nov 08 13:44:51 server systemd[1]: Starting Refresh fwupd metadata and update motd...
Nov 08 13:44:51 server systemd[1]: fwupd-refresh.service: Main process exited, code=exited, status=1/FAILURE
Nov 08 13:44:51 server systemd[1]: fwupd-refresh.service: Failed with result 'exit-code'.
Nov 08 13:44:51 server systemd[1]: Failed to start Refresh fwupd metadata and update motd.
```

I noticed this different systems running on `nixos-unstable`. Any idea ?
