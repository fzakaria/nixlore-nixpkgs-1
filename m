From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 08:26:20 +0000
Message-ID: <356803.c2482255719@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2482255719
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have anything on your network intercepting DNS requests and redirecting them to a different DNS server? Do you have any non-default settings for DNS or IPv6? `::ffff:8.8.8.8` is the IPv6 compatibility address for `8.8.8.8`.

It looks as though all my DNS requests are going straight to my router, and I'm using the default DNS settings on my mac and router. 

> IME dnspython does impure stuff with networking. I have my home network configured to redirect DNS requests to my internal server (because some Android phones hardcode a resolver, which prevents resolving network-local names). That breaks building dnspython unless I temporarily disable the redirect.

Is there a way to disable the test doing impure stuff? 

One change on my end that I can think of is an update to macOS 15.1 (24B83). However, previous versions of nixpkgs still work on my current system:

> Not sure if this will help, but I was walking back through my flake.lock history to check what changed when the error occured:
