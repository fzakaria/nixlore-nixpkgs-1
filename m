From: "dimkNevidimk" <dimkNevidimk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 25 Jun 2025 21:15:15 +0000
Message-ID: <406725.c3006168633@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3006168633
X-GitHub-Login: dimkNevidimk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that my issue 'Firefox is not able to connect to _most_ of the websites' is not related to `nordvpn` package.

That was quite a funny debugging story, but in the end it turns out that it was my ISP, and setting `sudo ip link set mtu 1280 nordlynx` fixed all the problems :)

Firefox timeouts on google.com with NordVPN (NordLynx protocol) connected
Basically, what I ended up doing was copying the request in cURL mode from developer tools in Firefox, and then I was able to reproduce the issue with cURL. I tried removing each offending header one-by-one to figure out that it was `Cookie` which caused cURL to fail with `curl: (56) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 0`, lol.

So an hour later I realized, that this probably has nothing to do with `Cookie` header, and that it is the length of the request which matters (Google just puts a lot into `Cookie`)..

After that, it was quite simple to find the solution.. - https://www.reddit.com/r/WireGuard/comments/tptr5c/no_https_traffic_from_a_specific_connection/
