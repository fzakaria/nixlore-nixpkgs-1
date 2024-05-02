From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Thu, 02 May 2024 03:14:02 +0000
Message-ID: <299409.c2089455617@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#issuecomment-2089455617
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't parse IPv4, but a subset of IPv4: `192.1` is not valid with this parser, though, it's a valid IP address.

Please provide sources next time. This is a deep rabbit hole of of RFCs and specifications.

[RFC 791][rfc791] specifies "Addresses are fixed length of four octets (32 bits)." in [Section 2.3](https://datatracker.ietf.org/doc/html/rfc791#section-2.3). [RFC 6943 Section 3.1.1][rfc6943-311] also defines an address this way. It also references [RFC3493 Section 6.1][rfc3493-61] and several functions from [IEEE 1003.1][ieee10031] for alternative implementations including octal and hexadecimal representations as well as representations with less than 4 parts. However, it categorizes these short hand forms as "loose" forms and mentions their issues with ambiguity and security. This ambiguity would have to be resolved before an implementation could be submitted.

Additionally, I referenced Python, Rust, and Haskell as references. As far as I can tell, none of them implement this short hand notation and only parse addresses where all 4 octets are present.
[Python's implementation][python-from-string]
[Rust's implementation][rust-new]
[Haskell's implementation][haskell-net-ipv4]

Finally, this is a MVP version of https://github.com/NixOS/nixpkgs/pull/258250 which was reduced in size and scope at @infinisil's request (and came with some design improvements). Adding short hand IP address parsing should not be included at this time to keep the scope small. It could be added as a feature in the future after a design has been submitted to mitigate the ambiguities. However, since 3 other major languages don't implement this, I don't see why we should either.

[rfc791]: https://datatracker.ietf.org/doc/html/rfc791
[rfc6943-311]: https://datatracker.ietf.org/doc/html/rfc6943#section-3.1.1
[rfc3493-61]: https://datatracker.ietf.org/doc/html/rfc3493#section-6.1
[ieee10031]: https://standards.ieee.org/ieee/1003.1/7101/

[rust-new]: https://doc.rust-lang.org/src/core/net/ip_addr.rs.html#438
[python-from-string]: https://github.com/python/cpython/blob/a37b0932285b5e883b13a46ff2a32f15d7339894/Lib/ipaddress.py#L1188
[haskell-net-ipv4]: https://hackage.haskell.org/package/ip-1.7.8/docs/Net-IPv4.html
