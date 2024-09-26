From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Thu, 26 Sep 2024 05:18:43 +0000
Message-ID: <343204.c2375892671@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2375892671
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The settings issue was home-made, by not having the network-manager changes (deprecation/replacement) cherry-picked - solved ✅
> 
> Can you try to switch to wireguard and connect to any server?
> 
> ```
> 2024-09-25T21:46:21.328844 | proton.vpn.core.connection:419 | INFO | CONN:STATE_CHANGED | Connecting
> 2024-09-25T21:46:21.448392 | proton.vpn.backend.linux.networkmanager.core.networkmanager:90 | INFO | VPN server REACHABLE.
> 2024-09-25T21:46:21.553695 | proton.vpn.backend.linux.networkmanager.protocol.wireguard.wireguard:275 | INFO | Waiting for agent status from node-de-22.protonvpn.net...
> 2024-09-25T21:46:21.553812 | proton.vpn.backend.linux.networkmanager.protocol.wireguard.local_agent.listener:62 | INFO | Starting agent listener...
> 2024-09-25T21:46:21.553867 | proton.vpn.backend.linux.networkmanager.protocol.wireguard.local_agent.listener:71 | INFO | Establishing agent connection...
> 2024-09-25T21:46:31.555696 | proton.vpn.backend.linux.networkmanager.protocol.wireguard.local_agent.listener:98 | WARNING | Agent connection timed out.
> 2024-09-25T21:46:31.555963 | proton.vpn.backend.linux.networkmanager.protocol.wireguard.wireguard:285 | INFO | Agent status received: Status(state=State.DISCONNECTED, reason=None)
> 2024-09-25T21:46:31.556237 | proton.vpn.core.connection:419 | INFO | CONN:STATE_CHANGED | Error
> 2024-09-25T21:46:31.556516 | proton.vpn.connection.states:351 | WARNING | Reached connection error state: Timeout (None)
> 2024-09-25T21:46:31.561803 | proton.vpn.app.gtk.services.reconnector.reconnector:192 | INFO | VPN connection drop was detected.
> 2024-09-25T21:46:31.562728 | proton.vpn.app.gtk.services.reconnector.reconnector:134 | INFO | Reconnection attempt #1 scheduled in 1.84 seconds.
> 2024-09-25T21:46:33.403318 | proton.vpn.app.gtk.services.reconnector.reconnector:217 | INFO | Reconnecting (attempt #1)...
> 2024-09-25T21:46:33.406964 | proton.vpn.core.connection:336 | INFO | CONN.CONNECT:START | Server: DE#358 / Domain: node-de-22.protonvpn.net / IP: 149.88.102.97 / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443]) / Protocol: wireguard / Backend: linuxnetworkmanager
> 2024-09-25T21:46:33.408027 | proton.vpn.core.connection:419 | INFO | CONN:STATE_CHANGED | Disconnecting
> 2024-09-25T21:46:33.453645 | proton.vpn.core.connection:419 | INFO | CONN:STATE_CHANGED | Disconnected
> 2024-09-25T21:46:33.454287 | proton.vpn.connection.persistence:111 | WARNING | CONN.PERSISTENCE:REMOVE | Connection persistence not found when trying to remove it: /home/sebtm/.cache/Proton/VPN/connection/connection_persistence.json
> ```
> 
> For me no connection is ever established always timeout - tried it without the network-manager update - same issue - checking with the team for reasons.

I can confirm. I'm seeing the same issue when I try to connect using Wireguard.
