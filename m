From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mullvad-vpn: Can't apply nftables exclude ruleset to allow local network connections
Date: Wed, 19 Feb 2025 21:14:15 +0000
Message-ID: <383466.c2669774781@nixpkgs.nixlore.dev>
In-Reply-To: <383466@nixpkgs.nixlore.dev>
References: <383466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383466#issuecomment-2669774781
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah, OK, I'm not sure how I missed it, but it does fix the problem. But I'm not sure how to integrate this into the NixOS configuration.

I found that this command alters `/etc/mullvad-vpn/settings.json`, but it's already filled with stuff. So just for LAN, there should be a `setting` option where daemon's settings can be set. But if you want to exclude some other IPs, then I think modifying the nftables ruleset is the only option.
