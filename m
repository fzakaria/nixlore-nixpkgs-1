From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Wed, 10 Apr 2024 11:44:38 +0000
Message-ID: <303078.c2047310667@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-2047310667
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think those errors are too much of a concern. Seems just like the error says duplicated names in the service files, which is more of a warning than an error.
> 
> You might open one of the service files and look if there are actually duplicated names inside.

Apr 10 13:03:34 nixos dbus-broker-launch[1445]: Ignoring duplicate name 'org.freedesktop.systemd1' in service file '/nix/store/kn72wm4pw2997yxpdvys2z1hvs4msa7p-system-path/share/dbus-1/services/org.freedesktop.systemd1.service'

file content 
```
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[D-BUS Service]
Name=org.freedesktop.systemd1
Exec=/nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin/false
User=root
```
