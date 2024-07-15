From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Mon, 15 Jul 2024 03:08:40 +0000
Message-ID: <294032.c2227631482@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2227631482
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erykwieliczko

> I ultimately opted for non-systemd setup because systemd+openvpn wasn't working in initrd.

Please open an issue, [openvpn is supposed to be working](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-initrd-networkd-openvpn.x86_64-linux).

Anyway, as for the original issue, I think it would make sense to have an alias command at `/bin/cryptsetup-askpass` that just runs `systemctl default` or `systemd-tty-ask-password-agent` simply for compatibility's sake, as we want to eventually make systemd initrd the default.
