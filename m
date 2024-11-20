From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 14:27:35 +0000
Message-ID: <357464.c2488731165@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2488731165
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sure. Thank for checking this out!

```
$ cat ~/.config/sway/config
# Default config for sway
#
# Copy this to ~/.config/sway/config and edit it to your liking.
#
# Read `man 5 sway` for a complete reference.
include /etc/sway/config.d/*

...
```
and
```
$ cat /etc/sway/config.d/*
# Import the most important environment variables into the D-Bus and systemd
# user environments (e.g. required for screen sharing and Pinentry prompts):
exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
```

The indicator that there is a problem is if
```
$ busctl --user introspect org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop
NAME                                       TYPE      SIGNATURE RESULT/VALUE FLAGS
...
org.freedesktop.portal.Realtime            interface -         -            -
.MakeThreadHighPriorityWithPID             method    tti       -            -
.MakeThreadRealtimeWithPID                 method    ttu       -            -
.MaxRealtimePriority                       property  i         20           emits-change
.MinNiceLevel                              property  i         -15          emits-change
.RTTimeUSecMax                             property  x         200000       emits-change
.version                                   property  u         1            emits-change
org.freedesktop.portal.Trash               interface -         -            -
.TrashFile                                 method    h         u            -
.version                                   property  u         1            emits-change
```
doesn't list `org.freedesktop.portal.ScreenCast`.

You can manually set the environment variable into you systemd user environment and restart the service to see the difference
```
$ systemctl --user import-environment NIX_XDG_DESKTOP_PORTAL_DIR
$ systemctl --user stop xdg-desktop-portal
$ busctl --user introspect org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop
NAME                                       TYPE      SIGNATURE RESULT/VALUE FLAGS
...
org.freedesktop.portal.Realtime            interface -         -            -
.MakeThreadHighPriorityWithPID             method    tti       -            -
.MakeThreadRealtimeWithPID                 method    ttu       -            -
.MaxRealtimePriority                       property  i         20           emits-change
.MinNiceLevel                              property  i         -15          emits-change
.RTTimeUSecMax                             property  x         200000       emits-change
.version                                   property  u         1            emits-change
org.freedesktop.portal.ScreenCast          interface -         -            -
.CreateSession                             method    a{sv}     o            -
.OpenPipeWireRemote                        method    oa{sv}    h            -
.SelectSources                             method    oa{sv}    o            -
.Start                                     method    osa{sv}   o            -
.AvailableCursorModes                      property  u         3            emits-change
.AvailableSourceTypes                      property  u         1            emits-change
.version                                   property  u         5            emits-change
org.freedesktop.portal.Trash               interface -         -            -
.TrashFile                                 method    h         u            -
.version                                   property  u         1            emits-change
```
