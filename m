From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Sun, 02 Feb 2025 18:41:17 +0000
Message-ID: <362132.c2629508278@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2629508278
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais To be honest, the more I read into this whole thing, the more confused I am---I don't think I'll be able to figure out what's "right"(TM) here. The only thing I know is that with the current state of things, a NixOS system that uses systemd-resolved won't be able to talk to itself via IPv6 when using its FQDN where public DNS records have proper AAAA records set up. And that seems bad.

That being said, from reading `hosts(5)`, the following caught my eye:

> [...] Optional aliases provide for name changes, alternate spellings, shorter hostnames, or generic hostnames (for example, localhost).

This seems to imply to me that `localhost` really should not be the canonical hostname for `127.0.0.1` or `::1`, but an alias, similar to the system's non-fully-qualified hostname. I didn't find any stronger statement than this, but it seems to suggest that the systems FQDN should arguably be the canonical hostname -- and that also happens to unbreak things for me.
