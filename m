From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 22:51:35 +0000
Message-ID: <356803.c2481648971@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2481648971
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have anything on your network intercepting DNS requests and redirecting them to a different DNS server? Do you have any non-default settings for DNS or IPv6? `::ffff:8.8.8.8` is the IPv6 compatibility address for `8.8.8.8`.

IME dnspython does impure stuff with networking. I have my home network configured to redirect DNS requests to my internal server (because some Android phones hardcode a resolver, which prevents resolving network-local names). That breaks building dnspython unless I temporarily disable the redirect.
