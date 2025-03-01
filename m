From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 01 Mar 2025 06:54:48 +0000
Message-ID: <385143.c2692021833@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2692021833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For a module to be incompatible with a package 14 days old, it needs to be very seriously unstable.

No, it doesn't. The smallest change in any module can already trigger serious bugs. Already a missing ``proxyWebsockets = true`` like which was required to get mobilizon back to work https://github.com/NixOS/nixpkgs/commit/611f4847de16748192a5103dacc15f2657c55fc6 can already break everything and render the program next to unusable.

> The only case I could think of would be a program completely changed its configuration, and the derivation has been updated alongside the module, to keep things working. This would happen only with pretty unstable packages, that I'd expect would also break in other ways relatively regularly.

The program doesn't need to completely change its config. It is enough to change one bit of its config which doesn't even need to be considered a breaking change by up stream. This could be as easy as a changed default which conflicts with NixOS, a new required nginx rule or a slightly changed regex for a location. Such changes happen to eg Nextcloud somewhat regular https://github.com/NixOS/nixpkgs/commit/71dd9c3d538195abdcdaf6b1afdcf72193dcaf0a or a changes like https://github.com/NixOS/nixpkgs/commit/c82195d9e82b28147e9a960f6d47ca9200228452  or https://github.com/NixOS/nixpkgs/commit/611f4847de16748192a5103dacc15f2657c55fc6 or https://github.com/NixOS/nixpkgs/commit/b069f4f185de0e12a6993b194f8fa72836747c56 .

> Also, and more importantly, if I had handled that issue manually, I would do exactly what desyncs do: use a a-few-days-old version of matrix-synapse until the rest is fixed, so that I could get the security fixes that land on nixpkgs — the gain/risk ratio is clearly beneficial IMO.

But then you are on your own and everyone will tell you that this is generally a bad idea to do. If issues like I linked above occur because of this module, we are probably unable to debug them or to provide any kind of support as we are basically undermining the basic promise of NixOS: to have a declarative config with one definitive source. We cannot promise this then anymore. Basically we would need to reject any issue that occurs when this module is enabled.

The more I think about this, the more I am against this insanity.

---

Basically any change where old code is removed from a module with an update now exposes a undefinable risk which could easily become a security risk. What if we remove a location rule which blocked access to some paths because the new version of a program no longer requires that and by accident the program no longer builds on aarch64? What then?

Just imagine that we removed https://github.com/NixOS/nixpkgs/commit/63ef0339923bb33aba54301d83ad7f047ee9a2f8 again because upstream removed the well known value?!

The idea behind this is madness. 

To list another commit which could easily break your system https://github.com/NixOS/nixpkgs/commit/6cd88104d77f2a92594eb24c5a6dd918c0aa5640
