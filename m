From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 16 Feb 2025 16:38:20 +0000
Message-ID: <381224.c2661515969@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2661515969
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should do it.  https://github.com/libguestfs/libguestfs/commit/3cad943a85c473f766aded8cc8299ed6e3e850cb
```
mkdir appliance
libguestfs-make-fixed-appliance appliance/
${pkgs.qemu-utils}/bin/qemu-img convert -f raw -O qcow2 appliance/root root.qcow2

install -m444 -D appliance/kernel $out/
install -m444 -D appliance/initrd $out/
install -m444 -D root.qcow2 $out/root
install -m444 -D appliance/README.fixed $out/
```

But for this to work `libguestfs/package.nix` `--enable-appliance-format-auto` must also be appended to the `configureFlags`.
