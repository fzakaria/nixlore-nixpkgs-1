From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost186 -> boost187
Date: Mon, 06 Jan 2025 13:56:49 +0000
Message-ID: <369118.c2573164552@nixpkgs.nixlore.dev>
In-Reply-To: <369118@nixpkgs.nixlore.dev>
References: <369118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369118#issuecomment-2573164552
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 8a80b63a714777da7c6f2949b3601c9d834ee6e1 `boost: boost186 -> boost187` broke `kea` build in `staging` as:

```
$ nix build --no-link -f. -L kea
...
kea> In file included from io_endpoint.cc:12:
kea> ../../../src/lib/asiolink/tcp_endpoint.h: In constructor 'isc::asiolink::TCPEndpoint::TCPEndpoint(const isc::asiolink::IOAddress&, short unsigned int)':
kea> ../../../src/lib/asiolink/tcp_endpoint.h:45:74: error: 'from_string' is not a member of 'boost::asio::ip::address'
kea>    45 |             new boost::asio::ip::tcp::endpoint(boost::asio::ip::address::from_string(address.toText()),
kea>       |                                                                          ^~~~~~~~~~~
```
