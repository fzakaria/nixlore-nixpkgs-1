From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Thu, 27 Feb 2025 08:20:45 +0000
Message-ID: <385348.c2687221033@nixpkgs.nixlore.dev>
In-Reply-To: <385348@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#issuecomment-2687221033
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, what's the default hostname if we don't specify any configure time option? Do we _need_ to set anything here?

We do in the context of NixOS because it has a specific default hostname. dhcpcd expects it to be `localhost` to set the hostname itself with the DHCP response.

https://github.com/NetworkConfiguration/dhcpcd/blob/f6983c18dbf7989f43a2838beeaf62a54c53ff1d/configure#L520
https://github.com/NetworkConfiguration/dhcpcd/blob/master/hooks/30-hostname.in#L57
