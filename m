From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Sun, 23 Jun 2024 14:59:53 +0000
Message-ID: <321935.c2185024609@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2185024609
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp

> I'm surprised we have to explicitly enable this?

I basically do the NixOS container setup here with Boot=false and Parameters set to the stage2 `init` script of a built nspawn container[1]. With that, `systemctl status` complained about cgroupsv1 being used (and cgroup accounting didn't work as a consequence for instance).

According to the sources[2] it's attempted to determine whether the installation supports that (i.e. the systemd version in it is sufficiently recent). This may work with other distros with a layout systemd expects, but I strongly suspect that the detection just fails with a NixOS in it and thus nspawn falls back to cgroupsv1.

[1] The main difference is that each container has its own store here, but that's not related since nixos-containers solved the issue the same way.
[2] https://github.com/systemd/systemd/blob/59a7019fee57b36a3deb470af09c0573de6f4a47/src/nspawn/nspawn.c#L531-L560
