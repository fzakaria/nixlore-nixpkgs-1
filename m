From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd-stage-1: Support resolved
Date: Tue, 21 May 2024 07:27:17 +0000
Message-ID: <304322.c2121940007@nixpkgs.nixlore.dev>
In-Reply-To: <304322@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322#issuecomment-2121940007
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp It is though. If I add `print(client.succeed("systemctl status dbus.socket dbus.service"))`, I get this:

```
client: must succeed: systemctl status dbus.socket dbus.service
(finished: must succeed: systemctl status dbus.socket dbus.service, in 0.01 seconds)
● dbus.socket - D-Bus System Message Bus Socket
     Loaded: loaded (/etc/systemd/system/dbus.socket; linked; preset: enabled)
     Active: active (running) since Tue 2024-05-21 07:26:24 UTC; 5s ago
   Triggers: ● dbus.service
     Listen: /run/dbus/system_bus_socket (Stream)
     CGroup: /system.slice/dbus.socket

May 21 07:26:24 localhost systemd[1]: Listening on D-Bus System Message Bus Socket.

● dbus.service - D-Bus System Message Bus
     Loaded: loaded (/etc/systemd/system/dbus.service; linked; preset: enabled)
     Active: active (running) since Tue 2024-05-21 07:26:24 UTC; 5s ago
TriggeredBy: ● dbus.socket
       Docs: man:dbus-daemon(1)
   Main PID: 99 (dbus-daemon)
      Tasks: 1 (limit: 1131)
     Memory: 388.0K (peak: 652.0K)
        CPU: 7ms
     CGroup: /system.slice/dbus.service
             └─99 /nix/store/pvyfwb5fyh0max87rkhch4ac4d9b90lq-dbus-1.14.10/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only

May 21 07:26:24 localhost systemd[1]: Starting D-Bus System Message Bus...
May 21 07:26:24 localhost systemd[1]: Started D-Bus System Message Bus.
```

And I can see them being started in the log early enough.
