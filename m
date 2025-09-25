From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Thu, 25 Sep 2025 15:12:49 +0000
Message-ID: <375352.c3334668169@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-3334668169
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tetov Thank you!

So the issue is as follows:

1. Without <https://github.com/NixOS/nixpkgs/pull/372967>, strongSwan will install its default configuration to `$out/etc` and subsequently look for configuration there. This implies that strongswan-starter (called strongswan by Nixpkgs and formerly by upstream) won’t pull in `/etc/ipsec.d/ipsec.nm-l2tp.secrets`, which networkmanager-l2tp expects it to. It also implies that strongswan-swanctl (called strongswan by recent upstream) will use the default `strongswan.conf` when starting unless `STRONGSWAN_CONF` is set in its environment (the NixOS module sets it while networkmanager-strongswan does not).

2. With <https://github.com/NixOS/nixpkgs/pull/372967>, strongSwan will _still_ install its default configuration to `$out/etc` (except `strongswan.conf` and `strongswan.d` which get lost for some reason) but subsequently look for configuration in `/etc`. This implies that the NixOS NetworkManager module needs to fully control the contents of `/etc/ipsec.secrets` per <https://github.com/NixOS/nixpkgs/pull/340325> to make networkmanager-l2tp work. This _also_ implies that neither networkmanager-l2tp (strongswan-starter) nor networkmanager-strongswan (strongswan-swanctl) will actually work, because both ultimately require `${STRONGSWAN_CONF-/etc/strongswan.conf}` at startup (an empty file works, an absent one doesn’t).

Hardcoding strongSwan to use its default configs, as (1) does, seems like an obviously bad idea. The precedent of `/etc/ipsec.secrets` in (2) would have us forcing the user’s `/etc/strongswan.conf` to either the empty string or the default config (`charon.load-modular = true`, etc.). But that also feels to me like a bad idea, as TBH does the mucking about with `/etc/ipsec.secrets` that created the precedent originally. I guess we could introduce a `STRONGSWAN_CONF` into the strongSwan daemon’s environment when it’s started by those plugins, but I don’t think there’s a similar mechanism for `ipsec.secrets`.

Ideas? (@Artturin @NickCao?)
