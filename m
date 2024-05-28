From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6: black screen with a cursor after login
Date: Tue, 28 May 2024 07:00:09 +0000
Message-ID: <315246.c2134481317@nixpkgs.nixlore.dev>
In-Reply-To: <315246@nixpkgs.nixlore.dev>
References: <315246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315246#issuecomment-2134481317
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it may be a race condition. Try `systemctl --user restart plasmashell.service` to check this guess.

It does not work.

> If not caused by this, write `export QT_LOGGING_RULES="org.kde.kactivities.*.debug=true"` in `~/.config/plasma-workspace/env/debug.sh` to enable debug log for KActivityManagerd (sadly, there is no debug log in KActivities library), and then open a tty/ssh and execute `dbus-monitor --session "interface='org.kde.ActivityManager'" &> dbus.log` to monitor any request to KAMD. Then switch back to SDDM and log in to Plasma. Finally, post the dbus.log and journalctl output here.

There are only two item in dbus.log:

```
signal time=1716878876.363339 sender=org.freedesktop.DBus -> destination=:1.3 serial=4294967295 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired
string ":1.3"
signal time=1716878876.363359 sender=org.freedesktop.DBus -> destination=:1.3 serial=4294967295 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
string ":1.3"
```

Here is `journalctl -b -1` after reboot: [journalctl.log](https://github.com/NixOS/nixpkgs/files/15465234/journalctl.log)
