From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Mon, 20 Jan 2025 18:07:15 +0000
Message-ID: <375352.c2603012307@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-2603012307
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be related to https://github.com/NixOS/nixpkgs/pull/372967

The log has

> Jan 19 00:23:18 laptop NetworkManager[3410]: Stopping strongSwan IPsec failed: starter is not running

Our strongSwan IPSec service is not `strongswan-starter` https://github.com/NixOS/nixpkgs/blob/4600bce022e41b89fbff6717f122cde94ad254c6/nixos/modules/services/networking/strongswan.nix#L179

strongswan-swanctl has strongswan-swanctl service https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/nixos/modules/services/networking/strongswan-swanctl/module.nix#L65

These files are in strongswan etc/systemd/system
```
==> strongswan.service <==
[Unit]
Description=strongSwan IPsec IKEv1/IKEv2 daemon using swanctl
After=network-online.target

[Service]
Type=notify
ExecStart=/nix/store/fjyigahx3nq4h1y2bnnkmfrlpvilj42s-strongswan-5.9.14/sbin/charon-systemd
ExecStartPost=/nix/store/fjyigahx3nq4h1y2bnnkmfrlpvilj42s-strongswan-5.9.14/sbin/swanctl --load-all --noprompt
ExecReload=/nix/store/fjyigahx3nq4h1y2bnnkmfrlpvilj42s-strongswan-5.9.14/sbin/swanctl --reload
ExecReload=/nix/store/fjyigahx3nq4h1y2bnnkmfrlpvilj42s-strongswan-5.9.14/sbin/swanctl --load-all --noprompt
Restart=on-abnormal

[Install]
WantedBy=multi-user.target
Alias=strongswan-swanctl.service

==> strongswan-starter.service <==
[Unit]
Description=strongSwan IPsec IKEv1/IKEv2 daemon using ipsec.conf
After=syslog.target network-online.target

[Service]
ExecStart=/nix/store/fjyigahx3nq4h1y2bnnkmfrlpvilj42s-strongswan-5.9.14/sbin/ipsec start --nofork
Restart=on-abnormal

[Install]
WantedBy=multi-user.target
```
