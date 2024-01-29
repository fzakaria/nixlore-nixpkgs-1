From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Mon, 29 Jan 2024 19:50:07 +0000
Message-ID: <284736.c1915446220@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1915446220
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `sudo systemctl status dbus` gives me this:
```
● dbus.service - D-Bus System Message Bus
     Loaded: loaded (/etc/systemd/system/dbus.service; linked; preset: enabled)
    Drop-In: /nix/store/4rbsgdcd1lg85r7ifs3yi45ljblf1xph-system-units/dbus.service.d
             └─overrides.conf
     Active: active (running) since Sat 2024-01-27 23:23:43 PST; 1 day 12h ago
TriggeredBy: ● dbus.socket
       Docs: man:dbus-daemon(1)
   Main PID: 1264 (dbus-daemon)
         IP: 0B in, 0B out
         IO: 12.2M read, 3.0M written
      Tasks: 1 (limit: 33496)
     Memory: 5.9M
        CPU: 55.253s
     CGroup: /system.slice/dbus.service
             └─1264 /nix/store/0b86bshwvbd6a7nwdqsb9p4yqlk6hi9a-dbus-1.14.10/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only

Jan 29 10:50:19 ulysses-legion-r7000 dbus-daemon[1264]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.6' (uid=0 pid=1361 comm="/nix/store/va1qpcmq3ywv749qhs0i71i8cf1dz6jm-networ" label="kernel")
Jan 29 10:50:19 ulysses-legion-r7000 dbus-daemon[1264]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Jan 29 10:59:42 ulysses-legion-r7000 dbus-daemon[1264]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.871' (uid=1000 pid=200502 comm="/etc/profiles/per-user/ulysses/bin/flameshot gui" label="kernel")
Jan 29 10:59:42 ulysses-legion-r7000 dbus-daemon[1264]: [system] Successfully activated service 'org.freedesktop.hostname1'
Jan 29 11:02:17 ulysses-legion-r7000 dbus-daemon[1264]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.6' (uid=0 pid=1361 comm="/nix/store/va1qpcmq3ywv749qhs0i71i8cf1dz6jm-networ" label="kernel")
Jan 29 11:02:18 ulysses-legion-r7000 dbus-daemon[1264]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Jan 29 11:02:43 ulysses-legion-r7000 dbus-daemon[1264]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.6' (uid=0 pid=1361 comm="/nix/store/va1qpcmq3ywv749qhs0i71i8cf1dz6jm-networ" label="kernel")
Jan 29 11:02:43 ulysses-legion-r7000 dbus-daemon[1264]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Jan 29 11:32:31 ulysses-legion-r7000 dbus-daemon[1264]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.6' (uid=0 pid=1361 comm="/nix/store/va1qpcmq3ywv749qhs0i71i8cf1dz6jm-networ" label="kernel")
Jan 29 11:32:31 ulysses-legion-r7000 dbus-daemon[1264]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
```
Seems healthy?
