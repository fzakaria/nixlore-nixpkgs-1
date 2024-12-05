From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Thu, 05 Dec 2024 23:18:35 +0000
Message-ID: <361163.c2521703012@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-2521703012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. It appears is a bug in GNOME Settings.

Whether the [button is visible](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/fd62b9016f0e9f2b5ae8a4affd65dbea088d7d6d/panels/system/cc-system-panel.c#L168-171) is controlled by the state of the [`gnome-remote-desktop.service`](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/fd62b9016f0e9f2b5ae8a4affd65dbea088d7d6d/panels/system/cc-systemd-service.h#L24) system systemd service. Now that calls a [D-Bus API](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/fd62b9016f0e9f2b5ae8a4affd65dbea088d7d6d/panels/system/cc-systemd-service.c#L41-70) that converts the variants into enum value. Unfortunately, the set of supported variants is [incomplete](https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.systemd1.html#Properties1) and does not contain `linked`, which is returned on NixOS:


```ShellSession
$ gdbus call --system \
                                                   --dest org.freedesktop.systemd1 \
                                                   --object-path /org/freedesktop/systemd1 \
                                                   --method org.freedesktop.systemd1.Manager.GetUnitFileState \
                                                   "gnome-remote-desktop.service"
('linked',)
```

I have opened an issue upstream: https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/3281

In the meanwhile, you should be able to set it up using `grdctl` CLI program.
