From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Sat, 27 Jul 2024 19:45:05 +0000
Message-ID: <326765.c2254237463@nixpkgs.nixlore.dev>
In-Reply-To: <326765@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#issuecomment-2254237463
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `mkNetworkingOption` and used `coercedTo` as suggested. Iiuc it will automatically convert a string version of an IP address to the parsed version (using `fromString`).
I returned back the second type `ipv6AddrAttrs`. I think it would be easier to document the code with it, we can just say it returns this type instead of mentioning all the returned attributes.

I see we can write modules.sh tests to check `mkNetworkingOption`, but I'll probably do that when adding ipv4.

Currently, the usage of the library is roughly as follows:
```nix
listen_addrs_ipv6 = mkNetworkingOption {
  type = 6;
};
...
${config.listen_addrs_ipv6.url}
# or
${(lib.network.ipv6.lastAddress config.listen_addrs_ipv6).addrCidr}
```
