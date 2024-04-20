From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Sat, 20 Apr 2024 09:42:15 +0000
Message-ID: <302771.c2067619901@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2067619901
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt my system with v36 cherry picked on top of its previous configuration and I have the same issues and lack of information.
During boot I see a couple of:

```
         Starting D-Bus System Message Bus...
[  OK  ] Started D-Bus System Message Bus.
```
(interleaved with other messages), but then

```
         Starting D-Bus System Message Bus...
[FAILED] Failed to start D-Bus System Message Bus.
See `systemctl status dbus-broker.service` for details.
```

After boot:
```
$ sudo systemctl status dbus-broker.service
× dbus-broker.service - D-Bus System Message Bus
     Loaded: loaded (/etc/systemd/system/dbus-broker.service; enabled; preset: enabled)
    Drop-In: /nix/store/a4imvc1007296c6df1jzdi24nmmwmvpg-system-units/dbus-broker.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Wed 2023-12-06 21:38:38 CET; 4 months 13 days ago
   Duration: 19ms
TriggeredBy: × dbus.socket
       Docs: man:dbus-broker-launch(1)
    Process: 1345 ExecStart=/nix/store/p6simchmdj87akn18y6b8wqqz0ysm0bk-dbus-broker-36/bin/dbus-broker-launch --scope system --audit (code=exited, status=1/FAILURE)
   Main PID: 1345 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 43ms

Notice: journal has been rotated since unit was started, output may be incomplete.

$ sudo systemctl status dbus.socket
× dbus.socket - D-Bus System Message Bus Socket
     Loaded: loaded (/etc/systemd/system/dbus.socket; linked; preset: enabled)
     Active: failed (Result: service-start-limit-hit) since Wed 2023-12-06 21:38:38 CET; 4 months 13 days ago
   Duration: 1.782s
   Triggers: ● dbus-broker.service
     Listen: /run/dbus/system_bus_socket (Stream)

Notice: journal has been rotated since unit was started, output may be incomplete.

# I don't know if calling this directly makes sense in any way
$ sudo /nix/store/p6simchmdj87akn18y6b8wqqz0ysm0bk-dbus-broker-36/bin/dbus-broker-launch --scope system --audit
No listener socket inherited
```

The notice and old timestamps are probably related to my "[Erase Your Darlings](https://grahamc.com/blog/erase-your-darlings/)" setup somehow?

Since @wegank has confirmed this is not a general `aarch64` issue I'm willing to accept this is somehow a problem related to my specific setup and I can just using regular old `dbus` for now.
