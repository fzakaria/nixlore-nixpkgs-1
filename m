From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 12:10:54 +0000
Message-ID: <287236.c1941378150@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-1941378150
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identified following things:
- Netbird actually puts config in `/etc/netbird/config.json` by default
	- will add migration script to cover it
- forgot to open up firewall for direct p2p communication over LAN
- `hardened` should limit access to the configuration socket (any user on the system is currently allowed to control it)
