From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Fri, 28 Jun 2024 09:50:00 +0000
Message-ID: <318712.rc1658445136@nixpkgs.nixlore.dev>
In-Reply-To: <318712.rc1655558886@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.rc1655558886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1658445136
X-GitHub-Login: woojiq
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

I agree, 128 sounds more logical if prefix length is omitted.

> I think we should be stricter with the user input and don't silently just set some prefix but instead fail saying that it's not a cidr address.

I added one `fromString` function and user can use both default and cidr notation. I don't see a reason to create two separate API functions like `fromString` and `fromCidrString`, because this can be easily observed from the passed string - if it contains a `/`, then we try to parse it as cidr notation.
