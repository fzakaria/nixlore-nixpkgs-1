From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Mon, 10 Jun 2024 06:01:39 +0000
Message-ID: <318604.c2157333575@nixpkgs.nixlore.dev>
In-Reply-To: <318604@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#issuecomment-2157333575
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a chance we can actually add a test for this?
> 
> Sure thing! A functional test or a test that the config is what we expect?

I was thinking about a VM test with a "server" configuring such a prefix in their RA announcements, and a client with `UsePREF64` set to true, then peeking at `networkctl` output to see it's there?

I didn't check but in case resolved already makes use of this information for AAAA record synthesis (or dnssec validation), doing a query for something with only a A record, and expecting to get back a synthesized record back could be tested too?

As far as sending any traffic is concerned, you could get some inspiration from our ipv6 prefix delegation test, but I assume we're still missing some CLAT in Linux?
