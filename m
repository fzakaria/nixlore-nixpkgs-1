From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Tue, 24 Dec 2024 08:32:47 +0000
Message-ID: <364078.c2560835044@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2560835044
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR / the release note makes it sound like the presharedKeyFile should 'just work' if I set a path `presharedKeyFile = "/etc/path/to/cred`, but that leads to:
```
/etc/systemd/network/40-wg2.netdev:13: Failed to read credential for wireguard key (PresharedKey=), ignoring assignment: No such file or directory
```
And then in the netdev config:
```
PresharedKey=@wireguard-wg2-<hash>-preshared-key
```
So question: Is this meant to work out of the box, or are there additional steps, and are those steps documented somewhere?
