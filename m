From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Fri, 27 Dec 2024 19:27:22 +0000
Message-ID: <364078.c2563972366@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2563972366
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, systemd is supposed to be reading the credential files on your behalf. The way its implemented here all credentials are listed in `systemd.services.systemd-networkd.serviceConfig.LoadCredential` (visible on the running system with `systemctl cat systemd-networkd.service | grep LoadCredential`) all credentials are referenced by `@name` (where `name` is the string before the `:` in the `LoadCredential`s) in the respective netdevs.

See https://www.freedesktop.org/software/systemd/man/latest/systemd.netdev.html#PresharedKey= and https://www.freedesktop.org/software/systemd/man/latest/systemd.netdev.html#PrivateKey= for how networkd can use credentials, see https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#LoadCredential=ID:PATH and https://systemd.io/CREDENTIALS/ for credentials in general
