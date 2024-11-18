From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Mon, 18 Nov 2024 20:18:20 +0000
Message-ID: <335846.c2484045773@nixpkgs.nixlore.dev>
In-Reply-To: <335846@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#issuecomment-2484045773
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's like 99% done the only thing that needs to be fixed is passing the config file for the individual autotiers to the fileSystem option. From the cli this is done by doing ```autotierfs -c (configFile) (mountPoint)``` but Idk how to replicate this with the fileSystem option/fuse.
It is currently trying to use ``/etc/autotier.conf `` which has the default/sample config so it hard errors the entire system and puts it into systemd recovery mode. I have tried passing ``-c (path)`` using ``fileSystems.<name>.options`` and adding it to the end of the device in ``fileSystems.<name>.device`` and neither worked.
