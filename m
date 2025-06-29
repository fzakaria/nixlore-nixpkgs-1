From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: VLAN interfaces are not brought up if systemd-resolved is enabled
Date: Sun, 29 Jun 2025 13:59:37 +0000
Message-ID: <349882.c3016724685@nixpkgs.nixlore.dev>
In-Reply-To: <349882@nixpkgs.nixlore.dev>
References: <349882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349882#issuecomment-3016724685
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I just encountered this issue too. It seem to affect all network interfaces that do not have any IP addresses configured.

There seem to be two possible paths how the `<interface>-netdev.service` unit is loaded:

- `network.target` > `network-addresses-<interface>.service` > `<interface>-netdev.service`
- `network-setup.service` > `<interface>-netdev.service`

I think the most sensible way is to make `network.target` depend on `<interface>-netdev.service` units directly, but I'm not sure if anything other breaks because of this.

In my setup I have a router that gets its default route by PPPoE, therefore it is not specified manually in scripted networking. The router speaks PPPoE in a vlan. After enabling systemd-resolved the PPPoE session does not come up again, because there is no vlan anymore to speak PPPoE in. This is completely unexpected behavior.
