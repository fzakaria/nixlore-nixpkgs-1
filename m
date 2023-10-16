From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostname --fqdn` broken with nsncd
Date: Mon, 16 Oct 2023 07:15:13 +0000
Message-ID: <261269.c1763868568@nixpkgs.nixlore.dev>
In-Reply-To: <261269@nixpkgs.nixlore.dev>
References: <261269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261269#issuecomment-1763868568
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nsncd tests fail at that PR

This is a pretty weird behavior. What's (likely) failing here is the IPv6 resolution of `localhost`. The test does pass on some NixOS setup, like my desktop (and the Ubuntu CI) but does fail on my laptop. I'm still not sure what's happening, `::1 localhost`  is present in `/etc/hosts`. There's something wrong with some NixOS setup, it'd be nice to fix that as well. By any chance, did you disable systemd-resolved?

Thanks for the heads up wrt. `dnsdomainname`. I'll have a look today.
