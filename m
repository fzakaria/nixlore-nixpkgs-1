From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Fri, 14 Mar 2025 20:07:08 +0000
Message-ID: <383499.c2725645959@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2725645959
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cert.pem should only be necessary for creating / managing tunnels. A tunnel config can include a tunnel secret which is all that is needed to connect and direct incoming traffic. This page should show the comparison between the two credentials: https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/do-more-with-tunnels/local-management/tunnel-permissions/.

I really appreciate your changes here as I had my own hack for passing my secret config into a container since the cloudflare setup didn't support systemd's LoadCredential (https://github.com/caffineehacker/nix/blob/0ea2d559bb6aa86421118731039b276eb471572d/containers/cloudflared.nix#L69)
