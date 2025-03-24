From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: file content missing in generated erofs when using overlay
Date: Mon, 24 Mar 2025 16:35:37 +0000
Message-ID: <392109.c2748743235@nixpkgs.nixlore.dev>
In-Reply-To: <392109@nixpkgs.nixlore.dev>
References: <392109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392109#issuecomment-2748743235
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found something new:
```console
nix-repl> (builtins.elemAt nixosConfigurations.SaltyKitkat.config.boot.initrd.systemd.mounts 1).options
"relatime,redirect_dir=on,metacopy=on,lowerdir=/run/nixos-etc-metadata::/etc-basedir,rw,upperdir=/sysroot/.rw-etc/upper,workdir=/sysroot/.rw-etc/work"
nix-repl> "${nixosConfigurations.SaltyKitkat.config.system.build.etcBasedir}"
"/nix/store/68n1pxl1dsijrrrr0z0pff3jxfbkszaa-etc-lowerdir"
```
The lowerdir seems not set correctly. It should be `/sysroot/nix/store/68n1pxl1dsijrrrr0z0pff3jxfbkszaa-etc-lowerdir`, but we got a `/etc-basedir`
