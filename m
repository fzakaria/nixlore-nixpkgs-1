From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swraid: enable it by default
Date: Mon, 14 Oct 2024 11:58:02 +0000
Message-ID: <348134.c2411008661@nixpkgs.nixlore.dev>
In-Reply-To: <348134@nixpkgs.nixlore.dev>
References: <348134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348134#issuecomment-2411008661
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes still seems to pollute the host witch a bunch of systemd units that are downright broken.

This needs to be fixed IMO.


```
[arian@utm:/etc/systemd/system]$ systemctl cat mdmonitor.service 
# /etc/systemd/system/mdmonitor.service
#  This file is part of mdadm.
#
#  mdadm is free software; you can redistribute it and/or modify it
#  under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.

[Unit]
Description=MD array monitor
DefaultDependencies=no
Documentation=man:mdadm(8)

[Service]
Environment=  MDADM_MONITOR_ARGS=--scan
EnvironmentFile=-/run/sysconfig/mdadm
ExecStartPre=-/usr/lib/mdadm/mdadm_env.sh
ExecStart=/nix/store/2hh5ld6cglkr59rx6h8w3z20qb0pbyvg-mdadm-4.3/sbin/mdadm --monitor $MDADM_MONITOR_ARGS

$ systemctl cat mdcheck_continue.service 
# /etc/systemd/system/mdcheck_continue.service
#  This file is part of mdadm.
#
#  mdadm is free software; you can redistribute it and/or modify it
#  under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.

[Unit]
Description=MD array scrubbing - continuation
ConditionPathExistsGlob=/var/lib/mdcheck/MD_UUID_*
Documentation=man:mdadm(8)

[Service]
Type=oneshot
Environment="MDADM_CHECK_DURATION=6 hours"
ExecStart=/usr/share/mdadm/mdcheck --continue --duration ${MDADM_CHECK_DURATION}
```
