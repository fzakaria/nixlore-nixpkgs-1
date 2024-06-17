From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Mon, 17 Jun 2024 15:03:29 +0000
Message-ID: <318712.rc1642962823@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1642962823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> +{ lib }:
> +{
> +  ipv6 = {
> +    /**
> +      Normalize an IPv6 address by removing the "::" compressions and padding
> +      them with the necessary number of zeros to create the correct address. Converts
> +      an address from the string to the list of strings which then can be parsed using
> +      `_parseNormalized`. Throws an error when the address is malformed.

Please talk about expanding and compressing, as that is the official lingo used in the RFC 4291. And make sure to reference RFC as the canonical source for these representations.

> Expand an IPv6 Address according to RFC 4291, by doing this and that
