From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Wed, 03 Apr 2024 05:15:41 +0000
Message-ID: <291339.c2033545540@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2033545540
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `g-r-d` has a few issues:

- Running most subcommands of `grdctl` gives a segfault. For example, running `grdctl rdp` produces the output `Segmentation fault (core dumped)`
- The system-wide `systemd` service for `g-r-d` doesn't start, but the user-specific one works fine.
- Most options under `g-c-s` -> `System` -> `Remote Login` are greyed out, even after authentication. This includes the `Port` option under the `How to Connect` section, along with all the fields under the `Login Details` section. If I open `g-c-s` in a terminal and click the `Remote Login` button, I get these warnings:
```
00:45:41.0608 cc-remote-session-page[33102]: WARNING: Failed to import newly generated certificates: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.RemoteDesktop was not provided by any .service files
00:45:41.1120 cc-remote-session-page[33102]: WARNING: Failed to enable RDP server: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.RemoteDesktop was not provided by any .service files
```

I think the 3rd issue I listed is possibly related to the 2nd one. Looking at the system-wide service file, it says:
```
[Unit]
Description=GNOME Remote Desktop

[Service]
Type=dbus
User=gnome-remote-desktop
BusName=org.gnome.RemoteDesktop
ExecStart=/nix/store/2ccw8ls9sy6faxi4c84x08diyhgdj40i-gnome-remote-desktop-46.0/libexec/gnome-remote-desktop-daemon --system
Restart=on-failure

[Install]
WantedBy=graphical.target
```

It seems that the `User` part of this could be an issue, because no `gnome-remote-desktop` user is actually created by the `g-r-d` service module. ~~Running command under the system-wide .service files' `ExecStart` directive manually works perfectly fine.~~ Running the `gnome-remote-desktop-daemon` with the `--system` subcommand appears to timeout, just as the service does.

**UPDATE**: Adding a `gnome-remote-desktop` semi-successfully starts the `g-r-d` service, and also fixes the segfaults of the `grdctl` subcommands. The issue now is that the service is stuck in the "activating" stage, timing out and restarting ad infinitum, with the output being:

`Init TPM credentials failed because Failed to initialize transmission interface context: tcti:IO failure, using GKeyFile as fallback`

**POSSIBLE SOLUTION**: Now I'm thinking that maybe the `Remote Login` options in `g-c--s` being greyed out and the `gnome-remote-desktop-daemon` failing to work with the `--system` subcommand can be fixed by adding a few things to the nixpkgs service module for `g-r-d`. It will need to replicate what's done by [these files in the `data` directory of `g-r-d`'s source code](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/tree/master/data?ref_type=heads). This includes creating a `gnome-remote-desktop` user with a home directory in `/var/lib`.

Relevant MRs and commits:
[MR to add graphical remote login](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/merge_requests/139) 
[MR that describes some of the mechanics remote login](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/342)
[Commit that adds the `--system` option](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/commit/25b9655107367669c09d64602ebe3b37dcdf5c5d)
