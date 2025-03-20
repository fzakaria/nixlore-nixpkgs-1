From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add webserver option with caddy
Date: Thu, 20 Mar 2025 10:57:02 +0000
Message-ID: <384565.r2702142762@nixpkgs.nixlore.dev>
In-Reply-To: <384565@nixpkgs.nixlore.dev>
References: <384565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384565#pullrequestreview-2702142762
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On a first glance I found a few differences already: I don't really trust the fcgi params being the same (and `/.well-known/acme-challenge` being redirected to `index.php` also looks suspicious). Also, at least the UA redirect to `/remote.php/webdav` seems missing, haven't checked further.

This exactly confirms the problem I have: Nextcloud requires non-trivial a reverse-proxy configuration in front. And supporting two of them will quickly cause them to diverge and be buggy.
There's this pre-RFC about writing hooks somewhere else for modules for use-cases like this.

But I'm strongly opposed to the idea of adding caddy in this module. :-1: from me.
