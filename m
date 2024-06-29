From: "erykwieliczko" <erykwieliczko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Sat, 29 Jun 2024 16:53:48 +0000
Message-ID: <294032.c2198260680@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2198260680
X-GitHub-Login: erykwieliczko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garret Farcaller is right. If you want to unlock the encryption in initrd:
Not using systemd? `/bin/cryptsetup-askpass`. Using systemd? `systemctl default`.

I ultimately opted for non-systemd setup because `systemd+openvpn` wasn't working in initrd.
