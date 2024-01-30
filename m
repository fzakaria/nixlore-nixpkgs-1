From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Tue, 30 Jan 2024 22:15:54 +0000
Message-ID: <284627.c1917989461@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#issuecomment-1917989461
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, ok, some things are certainly a little weird here. This is the `firewall.service` unit on my desktop, which is using the `firewall-iptables.nix` module:

```
[Unit]
After=systemd-modules-load.service
Before=network-pre.target shutdown.target
ConditionCapability=CAP_NET_ADMIN
Conflicts=shutdown.target
DefaultDependencies=false
Description=Firewall
Wants=network-pre.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/q0rybps0wzwmfzs0b8j0fgqnalw9452d-glibc-locales-2.38-27/lib/locale/locale-archive"
Environment="PATH=/nix/store/rlzj9kibq5shcl39b7iswrw45fnfsk4s-iptables-1.8.10/bin:/nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin:/nix/store/4ajik70nplhkb8ndn3gqh7v0b09hmvg9-f>
Environment="TZDIR=/nix/store/g4bk1chlkfw18f6zkljygxp3r4yi8m48-tzdata-2023d/share/zoneinfo"
X-ReloadIfChanged=true
ExecReload=@/nix/store/h0w08i955y7c1qcpixjlv5yalazrg4nv-firewall-reload/bin/firewall-reload firewall-reload
ExecStart=@/nix/store/b6id5z0dz2fzma71smjy9jdp8m3wmq9l-firewall-start/bin/firewall-start firewall-start
ExecStop=@/nix/store/d2gn8bxp406llh8v65r7z1ch4w1gklj9-firewall-stop/bin/firewall-stop firewall-stop
RemainAfterExit=true
Type=oneshot

[Install]
WantedBy=sysinit.target
```

The dependencies and ordering here are strange. It is wanted by `sysinit.target`, but due to `DefaultDependencies=no` it is not ordered before `sysinit.target`. It *is* ordered before `network-pre.target`, but that target is *not* ordered before `sysinit.target`. It is *only* ordered after `systemd-modules-load.service`, and not `local-fs.target`. So the firewall-iptables module is probably wrong.

> (and don't have the shutdown.target in conflicts). Maybe because they don't want to turn the firewall off on shutdown?

@flokli This is interesting. I can see how this would have some security benefit, I suppose. But it seems niche? I'd like for someone more well versed in network security to chime in.

Given all this, I'm tempted to say that *both* the nftables and iptables firewall modules should use the following dependencies and ordering.

```
unitConifg.DefaultDependencies = false;
wants = ["network-pre.target"];
after = ["sysinit.target"];
before = ["network-pre.target" "shutdown.target"];
conflicts = ["shutdown.target"];
wantedBy = ["multi-user.target"];
```

Except that I think it's possible we don't want the `shutdown.target` parts.

Note that this does not order `Before=multi-user.target`. I don't see a need for such an ordering. It only needs to be ordered before network management daemons, which will have `After=network-pre.target`.
