From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Fri, 27 Dec 2024 18:30:14 +0000
Message-ID: <364078.c2563937238@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2563937238
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stab in the dark, but: What happens if you set the name of the peer manually to something simple (instead of letting it use the public key automatically)?

Sadly did not help. I checked the contents of 40-wg2.netdev and it looks like `PresharedKey=@wireguard-wg2-customname-preshared-key` it still says:

```
/etc/systemd/network/40-wg2.netdev:13: Failed to read credential for wireguard key (PresharedKey=), ignoring assignment: No such file or directory
```

Interestingly, it looks like the root is not mounted before this error message. I see for example `wg2: netdev ready` before `Reached target Local File Systems`, separated by a timestamp of one second. Could that be relevant? Some things have (/sysroot) been mounted by that point but not /home, and not `/mnt/myroot` (which is a secondary mount for my root filesystem, I actually don't see the primary root mount listed in the systemd log output).
