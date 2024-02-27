From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nebula Failed to start DNS server
Date: Tue, 27 Feb 2024 16:16:00 +0000
Message-ID: <291755.c1966923259@nixpkgs.nixlore.dev>
In-Reply-To: <291755@nixpkgs.nixlore.dev>
References: <291755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291755#issuecomment-1966923259
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on a quick search, it seems adding
```
AmbientCapabilities=CAP_NET_BIND_SERVICE
```
To the systemd service might fix it, however the official systemd service in the nebula repo doesn't seem to include such a line: https://github.com/slackhq/nebula/blob/master/dist/fedora/nebula.service

I wonder if this issue occurs due to the extra hardening lines in the NixOS nebula systemd service definition
