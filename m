From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Fri, 02 Feb 2024 15:23:16 +0000
Message-ID: <285627.c1924093774@nixpkgs.nixlore.dev>
In-Reply-To: <285627@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#issuecomment-1924093774
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my Testing, the only time a local Transfer happened was when setting:
```
networking.firewall = {
  allowedTCPPorts = [ 27036 27040 ];
  allowedUDPPorts = [ 27036 ];
};
```
In my setup I didn't activate `remotePlay.openFirewall`, which also adds 27036 to the TCP Ports.

To me this implies that `localNetworkTransfers.openFirewall` should also activate `remotePlay.openFirewall` (or throw an assertion if `remotePlay.openFirewall` isn't true).
