From: "erykwieliczko" <erykwieliczko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Sat, 04 May 2024 15:24:40 +0000
Message-ID: <294032.c2094257443@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2094257443
X-GitHub-Login: erykwieliczko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSH rejects connection without any meaningful error if a shell doesn't exist.
`/bin/cryptsetup-askpass` exists in an initrd without systemd, but disappears when systemd is enabled.
If you set `boot.initrd.systemd.users.root.shell = "/bin/sh"` the SSH will work fine. Or don't define it at all.

I think that the issue doesn't exist and can be closed.
