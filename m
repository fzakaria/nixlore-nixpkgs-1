From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Sat, 22 Jun 2024 10:05:05 +0000
Message-ID: <318712.rc1649622913@nixpkgs.nixlore.dev>
In-Reply-To: <318712.rc1644975645@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.rc1644975645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1649622913
X-GitHub-Login: woojiq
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

I think we can use reserved ip in examples but for testing purpose reserved ip might not be enough.
