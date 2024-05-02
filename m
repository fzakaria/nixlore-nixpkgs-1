From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.rsyncd.port` doesn't change the port
Date: Thu, 02 May 2024 13:06:48 +0000
Message-ID: <304293.c2090457628@nixpkgs.nixlore.dev>
In-Reply-To: <304293@nixpkgs.nixlore.dev>
References: <304293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304293#issuecomment-2090457628
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix module generates `rsyncd.conf` in the following form:
```ini
[global]
port=873
```

According to the [man page](https://linux.die.net/man/5/rsyncd.conf),
> The first parameters in the file (before a [module] header) are the global parameters.

Meaning that we should omit the section title `[global]` when generating ini file.

It could be fixed by replacing `pkgs.formats.ini` with `pkgs.formats.iniWithGlobalSection`, but that would be a breaking change. Maybe we could still accept `pkgs.formats.ini`, but convert it to `iniWithGlobalSection` internally.
