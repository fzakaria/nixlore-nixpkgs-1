From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 19:56:12 +0000
Message-ID: <318712.rc1644975645@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644975645
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/network.sh b/lib/tests/network.sh
> @@ -0,0 +1,84 @@
> [...]
> +expectSuccess 'ipv6.fromString "::1"'                                     '[0,0,0,0,0,0,0,1]'
> +expectSuccess 'ipv6.fromString "::ffff"'                                  '[0,0,0,0,0,0,0,65535]'
> +expectSuccess 'ipv6.fromString "::000f"'                                  '[0,0,0,0,0,0,0,15]'
> +expectSuccess 'ipv6.fromString "::1:1:1:1:1:1:1"'                         '[0,1,1,1,1,1,1,1]'
> +expectSuccess 'ipv6.fromString "1::"'                                     '[1,0,0,0,0,0,0,0]'
> +expectSuccess 'ipv6.fromString "1:1:1:1:1:1:1::"'                         '[1,1,1,1,1,1,1,0]'
> +expectSuccess 'ipv6.fromString "1:1:1:1::1:1:1"'                          '[1,1,1,1,0,1,1,1]'
> +expectSuccess 'ipv6.fromString "1::1"'                                    '[1,0,0,0,0,0,0,1]'

A bit nitpicky maybe, but we should adhere to RFCs and use internet resources reserved for documentation, see [RFC3849](https://datatracker.ietf.org/doc/html/rfc3849).
