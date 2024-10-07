From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: support systemd-creds in WireGuard
Date: Mon, 07 Oct 2024 11:51:06 +0000
Message-ID: <346964.c2396711738@nixpkgs.nixlore.dev>
In-Reply-To: <346964@nixpkgs.nixlore.dev>
References: <346964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346964#issuecomment-2396711738
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, you can also create a credential called `network.wireguard.private.<netdev name>` on the systemd-networkd service, and then it will be picked up automatically by the netdev with the specified name, so you don't set `PrivateKey` nor `PrivateKeyFile` in the netdev config.

But probably a good idea anyway to allow people to use other credentials too if they want to do so.
