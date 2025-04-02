From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Wed, 02 Apr 2025 10:59:43 +0000
Message-ID: <343254.c2772201733@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2772201733
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > stat("/usr/bin/nvidia-modprobe", 0x7ffd9152d5b0) = -1 ENOENT (No such file or directory)
> > > > openat(AT_FDCWD, "/dev/nvidia-uvm", O_RDWR|O_CLOEXEC) = -1 ENOENT (No such file or directory)
> > > > openat(AT_FDCWD, "/dev/nvidia-uvm", O_RDWR) = -1 ENOENT (No such file or directory)
> > > > ioctl(-2, _IOC(_IOC_NONE, 0, 0x2, 0x3000), 0) = -1 EBADF (Bad file descriptor)
> > > 
> > > 
> > > Are you running this inside a namespace with any kind of confinement? Systemd service, `DynamicUser`, `ProtectXXXXXX`, `DevicePolicy`?
> > 
> > 
> > No, not that I know of...
> 
> Does /dev/nvidia-uvm exist for you outside the sandbox? We've had several reports on failing to softload nvidia-uvm iirc

No it does not.
