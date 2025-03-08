From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/coturn: boot-time race causes late-initialised network interfaces to not be usable
Date: Sat, 08 Mar 2025 15:37:42 +0000
Message-ID: <388235.c2708358056@nixpkgs.nixlore.dev>
In-Reply-To: <388235@nixpkgs.nixlore.dev>
References: <388235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388235#issuecomment-2708358056
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the default NixOS configuration satisfies `network-online.target` as soon as dhcpcd is running?

```
# systemctl list-dependencies network-online.target
network-online.target
● └─dhcpcd.service
```

Maybe this is more rightly a NixOS-wide issue, then (in terms of this footgun existing).

I will try to switch to `systemd-networkd`
