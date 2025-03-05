From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 17:26:14 +0000
Message-ID: <386060.c2701605599@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2701605599
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests fail on dnsmasq getting blocked.

This is because I'm only trying to fix instance creation initially, which just need to handle `tar`'s AA usage. I don't use Incus network since I just bridge it with host interfaces.

`dnsmasq` also has its own [AA profile](https://github.com/lxc/incus/blob/main/internal/server/apparmor/network_dnsmasq.go), so its rule must also be studied. Though at this point I might as well use wildcard rules since it will become unmaintainable [very quickly](https://github.com/search?q=repo%3Alxc%2Fincus%20template.Must&type=code).
