From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: DNS / `systemd-resolved` should work alongside `boot.initrd.systemd.network`
Date: Wed, 03 Apr 2024 19:34:37 +0000
Message-ID: <301333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301333
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be great to handle DHCP and/or `systemd-networkd` provided DNS configuration in systemd-backed initrd. It came as a surprise to me that it doesn't work yet.

After many trials and errors (i actually run out of NixOS generations during last attempt) I got my clevis-backed network unlock of LUKS volume at [this commit](https://github.com/nazarewk-iac/nix-configs/commit/b9c90f6054b6032b176c17ae559f5825faa500d1), after few hours of debugging DNS-based Tang server URLs I learned that DNS is not supported at all here.

### Steps to reproduce

1. `boot.initrd.network.enable = true` and configure some ethernet NIC
	- optionally `boot.initrd.systemd.network.wait-online.enable = true`, it should fail during initrd
2. do somethin that drops you into emergency shell
3. try to resolve any domain: won't work
4. try to `curl` your router by it's IP address: will work just fine

## Technical details

Looks like `systemd-networkd` is supported inside `initrd`, but `systemd-resolved` is not, the Matric threads are at:
- https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$5pppFr0NmDHG_TbZsCMIQL9HZYnaM2YVuuipiyh8Yf4?via=nixos.org&via=matrix.org&via=tchncs.de
- https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$3hSA0f_B8hM9ozwlb852SO3DSvo_Wu3DgMzzkSlx-C0?via=nixos.org&via=matrix.org&via=tchncs.de

@lilyinstarlight mentioned getting `systemd-resolved` to work in `initrd` would require getting `dbus` to work there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301333
