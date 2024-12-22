From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 22 Dec 2024 20:56:27 +0000
Message-ID: <367370.c2558596716@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2558596716
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is your setting for `networking.useNetworkd`?

This looks like there are possibly a few race conditions. One where DNS lookups for a Wireguard peer address race with your DNS server becoming reachable, and another where creation of the Wireguard interface by networkd races with the configuration of `use_tempaddr`. I think that latter piece might be unique to scripted networking, though.
