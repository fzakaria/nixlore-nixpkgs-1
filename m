From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: make default_hostname distribution default
Date: Fri, 31 Jan 2025 19:39:19 +0000
Message-ID: <359571.c2628228896@nixpkgs.nixlore.dev>
In-Reply-To: <359571@nixpkgs.nixlore.dev>
References: <359571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359571#issuecomment-2628228896
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change brings a regression because this breaks hostname fetching from DHCP with dhcpcd. The default behaviour of dhcpcd is to change the hostname only if it is `localhost` or `localhost.localdomain`. Before this change, the default hostname was `localhost` when `networking.hostName` was explicitly set to an empty string but now it is `nixos` so dhcpcd doesn't set the hostname anymore. To me this can have large consequences for users of NixOS in cloud environments or with network boot.
