From: "lucat1" <lucat1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-resolved EACCESS when sending DNS over VPN
Date: Sun, 17 Nov 2024 16:00:12 +0000
Message-ID: <356678.c2481328790@nixpkgs.nixlore.dev>
In-Reply-To: <356678@nixpkgs.nixlore.dev>
References: <356678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356678#issuecomment-2481328790
X-GitHub-Login: lucat1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since realized that this also happened when the same nameserver is used when I connect to the university wifi.

This made me think that perhaps the issue lies in DNS over TLS, and in fact - that was the case.

So even though I'm setting `DNSOverTLS=opportunistic` it still tries and fails to use it. Perhaps my university's DNS server advertises as supporting DNS over TLS but then it doesn't? We can probably close this as this issue is likely more related to `resolved` or my specific use case than anything else.
