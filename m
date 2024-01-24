From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Wed, 24 Jan 2024 13:10:12 +0000
Message-ID: <281924.c1908093344@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#issuecomment-1908093344
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to dig deeper into this, but apparently ceph is broken on nixos-unstable and master.

The first point in #242152 also mentions:

> Use template service files, particularly for the OSD daemons.

I'm wondering how this plays together with this approach, just want to make sure we don't put ourselves into one corner where it's harder to navigate out of.

Spelunking around in (a successful) build, there's [ceph-volume-systemd](https://docs.ceph.com/en/quincy/man/8/ceph-volume-systemd/#:~:text=ceph%2Dvolume%2Dsystemd%20is%20a,volume%20for%20activation%20purposes%20only.), which normally seems to get be called by a `ceph-volume@…` template unit (which we don't ship in NixOS yet).

It seems it takes care of all the necessary activation bits mentioned under the hood as well, so moving to template units should would the necessity for the unit file introduced here alltogether.
