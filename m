From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Tue, 21 Nov 2023 13:08:22 +0000
Message-ID: <268552.c1820894614@nixpkgs.nixlore.dev>
In-Reply-To: <268552@nixpkgs.nixlore.dev>
References: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552#issuecomment-1820894614
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why docker used `devicemapper` in the first place, it should try a bunch of storage drivers and the first one working. Which should be "zfs" anyway, without the need for specifying it. Something is not having sensible defaults here, no idea if it's the nixos-module or docker itself.

That's a very long story 👼🏼. Initially it defaulted to `aufs`, then to different ones. It does do a little bit of this, depending on what it sees, it used one or the other (if not explicitely configured). But it's always better to be explicit in setting the `storageDriver` in `docker`.
