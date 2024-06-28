From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Fri, 28 Jun 2024 09:21:56 +0000
Message-ID: <318712.rc1658412125@nixpkgs.nixlore.dev>
In-Reply-To: <318712.rc1655452256@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.rc1655452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1658412125
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +  ipv6Bits = 128;
> +  ipv6Pieces = 8;
> +  ipv6PieceBits = 16;
> +in
> +let
> +  /**
> +    Expand an IPv6 address by removing the "::" compression and padding them

RFC 4291:

> In order to make writing addresses containing zero bits easier, a special syntax is available to compress the zeros.

> or in compressed form:
