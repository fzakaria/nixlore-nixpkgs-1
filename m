From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2023.10.0 -> 2024.1.5
Date: Mon, 05 Feb 2024 09:17:11 +0000
Message-ID: <285727.c1926533698@nixpkgs.nixlore.dev>
In-Reply-To: <285727@nixpkgs.nixlore.dev>
References: <285727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285727#issuecomment-1926533698
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z INF cloudflared will not automatically update if installed by a package manager.
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z INF Initial protocol quic
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z INF ICMP proxy will use 192.168.0.100 as source for IPv4
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z INF ICMP proxy will use fe80::1e83:41ff:fe40:eaca in zone eno1 as source for IPv6
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z INF Starting metrics server on 127.0.0.1:39561/metrics
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.192.107
Feb 05 11:15:18 serara cloudflared[388750]: 2024-02-05T09:15:18Z INF Retrying connection in up to 2s connIndex=0 event=0 ip=198.41.192.107
Feb 05 11:15:19 serara cloudflared[388750]: 2024-02-05T09:15:19Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.200.73
Feb 05 11:15:19 serara cloudflared[388750]: 2024-02-05T09:15:19Z INF Retrying connection in up to 4s connIndex=0 event=0 ip=198.41.200.73
Feb 05 11:15:23 serara cloudflared[388750]: 2024-02-05T09:15:23Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.200.43
Feb 05 11:15:23 serara cloudflared[388750]: 2024-02-05T09:15:23Z INF Retrying connection in up to 8s connIndex=0 event=0 ip=198.41.200.43
Feb 05 11:15:27 serara cloudflared[388750]: 2024-02-05T09:15:27Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.192.37
Feb 05 11:15:27 serara cloudflared[388750]: 2024-02-05T09:15:27Z INF Retrying connection in up to 16s connIndex=0 event=0 ip=198.41.192.37
Feb 05 11:15:39 serara cloudflared[388750]: 2024-02-05T09:15:39Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.200.113
Feb 05 11:15:39 serara cloudflared[388750]: 2024-02-05T09:15:39Z INF Retrying connection in up to 32s connIndex=0 event=0 ip=198.41.200.113
Feb 05 11:16:08 serara cloudflared[388750]: 2024-02-05T09:16:08Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.200.43
Feb 05 11:16:08 serara cloudflared[388750]: 2024-02-05T09:16:08Z INF Retrying connection in up to 1m4s connIndex=0 event=0 ip=198.41.200.43
Feb 05 11:16:38 serara cloudflared[388750]: 2024-02-05T09:16:38Z ERR Failed to create new quic connection error="failed to dial to edge with quic: INTERNAL_ERROR (local): tls: CurvePreferences includes unsupported curve" connIndex=0 event=0 ip=198.41.192.37
Feb 05 11:16:38 serara cloudflared[388750]: 2024-02-05T09:16:38Z INF Retrying connection in up to 1m4s connIndex=0 event=0 ip=198.41.192.37
```

New versions of cloudflared must be compiled with their [fork](https://github.com/cloudflare/go
) of go compiler: https://github.com/cloudflare/cloudflared/issues/1151#issuecomment-1888738119
This probably should be reverted
