From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Wed, 26 Jun 2024 21:43:55 +0000
Message-ID: <318712.rc1655558886@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1655558886
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,143 @@
> [...]
> +        splittedLength = length splitted;
> +      in
> +      if splittedLength == 1 then # [ ip ]
> +        {
> +          address = parseIpv6FromString apiName addr;
> +          prefixLength = 64; # /64 is a standard size IPv6 subnet as defined by the IETF.
> +        }
> +      else if splittedLength == 2 then # [ ip subnet ]

I think we should be stricter with the user input and don't silently just set some prefix but instead fail saying that it's not a cidr address.
Also, usually the assumption I'm familiar with if you just don't specify a prefix is that you get a /128.
